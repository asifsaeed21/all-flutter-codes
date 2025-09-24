import 'package:flutter/material.dart';
import 'package:mvvvm_project/utils/routes/routes_name.dart';
import 'package:provider/provider.dart';
import '../res/components/round_button.dart';
import '../utils/utils.dart';
import '../veiw_model/auth_veiw_model.dart';

class SignupVeiw extends StatefulWidget {
  const SignupVeiw({super.key});

  @override
  State<SignupVeiw> createState() => _SignupVeiwState();
}

class _SignupVeiwState extends State<SignupVeiw> with SingleTickerProviderStateMixin {
  final ValueNotifier<bool> _obsecurePassword = ValueNotifier<bool>(true);
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final FocusNode emailFocusnode = FocusNode();
  final FocusNode passwordFocusnode = FocusNode();
  final _formKey = GlobalKey<FormState>();

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<Color?> _appBarTextColorAnimation;

  @override
  void initState() {
    super.initState();

    // Initialize animation controller and animations
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _fadeAnimation = Tween<double>(begin: 0.5, end: 1).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ),
    );

    _scaleAnimation = Tween<double>(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ),
    );

    _appBarTextColorAnimation = ColorTween(
      begin: Colors.white.withOpacity(0.7),
      end: Colors.white,
    ).animate(_animationController);
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    emailFocusnode.dispose();
    passwordFocusnode.dispose();
    _obsecurePassword.dispose();
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _handleSignup(BuildContext context) async {
    if (_formKey.currentState?.validate() ?? false) {
      final authViewModel = Provider.of<AuthViewModel>(context, listen: false);

      Map data = {
        "email": _emailController.text.trim(),
        "password": _passwordController.text.trim(),
      };

      // Check email format first
      if (!_isValidEmail(data["email"])) {
        Utils.flushbaderrormessages('Please enter a valid email', context);
        return;
      }

      // Check password length
      if (data["password"].length < 6) {
        Utils.flushbaderrormessages('Password must be at least 6 characters', context);
        return;
      }

      // Call signup API
      await authViewModel.SignupAPI(data, context);
    }
  }

  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  @override
  Widget build(BuildContext context) {
    final authViewModel = Provider.of<AuthViewModel>(context);
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E88E5), // Blue color
        elevation: 0,
        title: AnimatedBuilder(
          animation: _animationController,
          builder: (context, child) {
            return Text(
              'Sign Up',
              style: TextStyle(
                color: _appBarTextColorAnimation.value,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            );
          },
        ),
        centerTitle: true,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.teal.shade50,
              Colors.teal.shade100,
              Colors.teal.shade200,
            ],
          ),
        ),
        child: SingleChildScrollView(
          child: SizedBox(
            height: size.height - AppBar().preferredSize.height,
            child: Center(
              child: Container(
                constraints: BoxConstraints(maxWidth: 500),
                margin: EdgeInsets.all(20),
                child: Card(
                  elevation: 8,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          FadeTransition(
                            opacity: _fadeAnimation,
                            child: ScaleTransition(
                              scale: _scaleAnimation,
                              child: Text(
                                'Create Account',
                                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.teal.shade700,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                          const SizedBox(height: 32),
                          TextFormField(
                            controller: _emailController,
                            keyboardType: TextInputType.emailAddress,
                            focusNode: emailFocusnode,
                            decoration: InputDecoration(
                              labelText: 'Email',
                              labelStyle: TextStyle(color: Colors.grey[600]),
                              prefixIcon: Icon(Icons.email, color: Colors.teal.shade700),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide(color: Colors.grey),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide(color: Colors.teal.shade700, width: 2),
                              ),
                              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter email';
                              }
                              if (!_isValidEmail(value)) {
                                return 'Please enter valid email';
                              }
                              return null;
                            },
                            onFieldSubmitted: (value) {
                              Utils.fieldfocusChange(context, emailFocusnode, passwordFocusnode);
                            },
                          ),
                          const SizedBox(height: 20),
                          ValueListenableBuilder(
                            valueListenable: _obsecurePassword,
                            builder: (context, value, child) {
                              return TextFormField(
                                controller: _passwordController,
                                obscureText: _obsecurePassword.value,
                                focusNode: passwordFocusnode,
                                decoration: InputDecoration(
                                  labelText: 'Password',
                                  labelStyle: TextStyle(color: Colors.grey[600]),
                                  prefixIcon: Icon(Icons.lock, color: Colors.teal.shade700),
                                  suffixIcon: IconButton(
                                    icon: Icon(
                                      _obsecurePassword.value ? Icons.visibility_off : Icons.visibility,
                                      color: Colors.teal.shade700,
                                    ),
                                    onPressed: () {
                                      _obsecurePassword.value = !_obsecurePassword.value;
                                    },
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: BorderSide(color: Colors.grey),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: BorderSide(color: Colors.teal.shade700, width: 2),
                                  ),
                                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter password';
                                  }
                                  if (value.length < 6) {
                                    return 'Password must be at least 6 characters';
                                  }
                                  return null;
                                },
                              );
                            },
                          ),
                          const SizedBox(height: 32),
                          RoundButton(
                            title: 'Sign Up',
                            loading: authViewModel.loading,
                            onPress: () => _handleSignup(context),
                            color: Colors.teal.shade700,
                          ),
                          const SizedBox(height: 20),
                          TextButton(
                            onPressed: () {
                              Navigator.pushNamed(context, RoutesNmae.login);
                            },
                            child: Text(
                              "Already have an account? Login",
                              style: TextStyle(color: Colors.teal.shade700),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
