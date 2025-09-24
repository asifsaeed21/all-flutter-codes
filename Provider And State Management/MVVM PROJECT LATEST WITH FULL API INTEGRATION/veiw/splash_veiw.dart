import 'package:flutter/material.dart';
import 'package:mvvvm_project/veiw/services/splash_services.dart';
import '../res/color.dart'; // Make sure to import your colors file

class SplashVeiw extends StatefulWidget {
  const SplashVeiw({super.key});

  @override
  State<SplashVeiw> createState() => _SplashVeiwState();
}

class _SplashVeiwState extends State<SplashVeiw> with SingleTickerProviderStateMixin {
  SplashServices splashServices = SplashServices();
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _rotateAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    // Initialize animation controller
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    // Define animations
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.5, curve: Curves.easeIn),
      ),
    );

    _rotateAnimation = Tween<double>(begin: 0.0, end: 2 * 3.14).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.3, 0.8, curve: Curves.elasticOut),
      ),
    );

    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.5, 1.0, curve: Curves.fastOutSlowIn),
      ),
    );

    // Start animations
    _controller.forward();

    // Start background color animation after a delay
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        setState(() {
          _isBackgroundAnimating = true;
        });
      }
    });

    // Call authentication check after 5 seconds
    Future.delayed(const Duration(seconds: 5), () {
      if (mounted) {
        splashServices.checkAuthentication(context);
      }
    });
  }

  bool _isBackgroundAnimating = false;
  final List<Color> _backgroundColors = [
    AppColors.primaryColor,
    AppColors.secondaryColor,
    AppColors.accentColor,
    AppColors.primaryColor,
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedContainer(
        duration: const Duration(seconds: 3),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          gradient: _isBackgroundAnimating
              ? LinearGradient(
            colors: _backgroundColors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            stops: const [0.1, 0.4, 0.7, 1.0],
          )
              : LinearGradient(
            colors: [AppColors.primaryColor, AppColors.primaryColor],
          ),
        ),
        child: Center(
          child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Opacity(
                  opacity: _fadeAnimation.value,
                  child: Transform.rotate(
                    angle: _rotateAnimation.value,
                    child: Transform.scale(
                      scale: _scaleAnimation.value,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.movie_filter,
                            size: 80,
                            color: AppColors.background,
                          ),
                          const SizedBox(height: 20),
                          Text(
                            'Movie App',
                            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                              color: AppColors.background,
                              fontWeight: FontWeight.bold,
                              shadows: [
                                Shadow(
                                  blurRadius: 10,
                                  color: Colors.black.withOpacity(0.3),
                                  offset: const Offset(2, 2),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
        ),
      ),
    );
  }
}