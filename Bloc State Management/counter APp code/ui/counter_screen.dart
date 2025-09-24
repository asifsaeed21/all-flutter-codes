import 'package:bloc_state_management/bloc/counter/counter_bloc.dart';
import 'package:bloc_state_management/bloc/counter/counter_event.dart';
import 'package:bloc_state_management/bloc/counter/counter_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  // Define masculine color palette
  static const Color darkBlue = Color(0xFF1A237E); // Deep indigo / navy
  static const Color steelBlue = Color(0xFF455A64); // Dark bluish-gray
  static const Color coolGray = Color(0xFFCFD8DC); // Light cool gray for background
  static const Color darkerCoolGray = Color(0xFFB0BEC5); // Slightly darker gray for contrast or animation
  static const Color accentOrange = Color(0xFFFF6F00); // A muted but distinct orange for accent
  static const Color whiteText = Colors.white;
  static const Color darkText = Color(0xFF263238); // For readability on light backgrounds

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CounterBloc, CounterState>(
      builder: (context, state) {
        // Determine target background color based on counter state for animation
        final TargetPlatform platform = Theme.of(context).platform;
        final bool isCounterPositive = state.counter > 0;
        final Color targetBackgroundColor = isCounterPositive ? coolGray : darkerCoolGray;

        return TweenAnimationBuilder<Color?>(
          tween: ColorTween(begin: coolGray, end: targetBackgroundColor),
          duration: const Duration(milliseconds: 500), // Duration of background color change
          builder: (BuildContext context, Color? animatedBackgroundColor, Widget? child) {
            return Scaffold(
              backgroundColor: animatedBackgroundColor ?? coolGray, // Animated background
              appBar: AppBar(
                backgroundColor: darkBlue, // Dark blue for AppBar
                title: const Center(
                  child: Text(
                    'Counter Example',
                    style: TextStyle(color: whiteText),
                  ),
                ),
                elevation: 4.0,
              ),
              body: child, // The main content passed as child
            );
          },
          child: Center( // This child is passed to TweenAnimationBuilder's builder
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // The AnimatedSwitcher for the counter text remains the same
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  transitionBuilder: (Widget child, Animation<double> animation) {
                    return FadeTransition(
                      opacity: animation,
                      child: ScaleTransition(
                        scale: animation,
                        child: child,
                      ),
                    );
                  },
                  child: Text(
                    key: ValueKey<int>(state.counter),
                    state.counter.toString(),
                    style: TextStyle(
                      fontSize: 72,
                      fontWeight: FontWeight.bold,
                      color: steelBlue, // Steel blue for counter text
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: accentOrange, // Accent color for increment
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      onPressed: () {
                        context.read<CounterBloc>().add(IncrementCounter());
                      },
                      child: const Text('Increment', style: TextStyle(color: whiteText)),
                    ),
                    const SizedBox(width: 20),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: steelBlue, // Steel blue for decrement
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      onPressed: () {
                        context.read<CounterBloc>().add(DecrementCounter());
                      },
                      child: const Text('Decrement', style: TextStyle(color: whiteText)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}