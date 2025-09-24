//  cityslicka

//   eve.holt@reqres.in
import 'package:flutter/material.dart';
import 'package:mvvvm_project/utils/routes/routes_name.dart';
import 'package:mvvvm_project/veiw_model/user_veiw_model.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<Color?> _appBarTextColorAnimation;

  @override
  void initState() {
    super.initState();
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
      begin: Colors.black,
      end: Colors.black,
    ).animate(_animationController);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final userViewModel = Provider.of<UserVeiwModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: AnimatedBuilder(
          animation: _animationController,
          builder: (context, child) {
            return Text(
              'Home',
              style: TextStyle(
                color: _appBarTextColorAnimation.value,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            );
          },
        ),
        backgroundColor: Colors.blue.shade700,
        elevation: 5,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              userViewModel.remove().then((_) {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  RoutesNmae.login,
                      (route) => false,
                );
              });
            },
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.blue.shade200,
              Colors.green.shade200,
            ],
          ),
        ),
        child: SingleChildScrollView(
          child: SizedBox(
            height: MediaQuery.of(context).size.height - AppBar().preferredSize.height,
            child: Center(
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  // Welcome Text
                  FadeTransition(
                    opacity: _fadeAnimation,
                    child: ScaleTransition(
                      scale: _scaleAnimation,
                      child: const Text(
                        'Welcome to Home Screen',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),

                  // First Horizontal Movie Scroll
                  Container(
                    height: 140,
                    margin: const EdgeInsets.all(15),
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: const [
                        _MovieBox('Inception', 'A mind-bending thriller'),
                        _MovieBox('Avengers', 'Earth\'s mightiest heroes'),
                        _MovieBox('Interstellar', 'Journey beyond stars'),
                        _MovieBox('Joker', 'Society turns dark'),
                      ],
                    ),
                  ),

                  // Second Horizontal Movie Scroll
                  Container(
                    height: 140,
                    margin: const EdgeInsets.all(15),
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: const [
                        _MovieBox('The Dark Knight', 'Gotham’s silent guardian'),
                        _MovieBox('Titanic', 'A timeless love story'),
                        _MovieBox('Avatar', 'Sci-fi fantasy world'),
                        _MovieBox('Spider-Man', 'Neighborhood superhero'),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Go to Splash button
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, RoutesNmae.splash);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green.shade700,
                      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Go to Splash',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Updated _MovieBox Widget
class _MovieBox extends StatelessWidget {
  final String title;
  final String description;

  const _MovieBox(this.title, this.description, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      margin: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.4),
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      padding: const EdgeInsets.all(12),
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: const TextStyle(
              fontSize: 13,
              color: Colors.black54,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}