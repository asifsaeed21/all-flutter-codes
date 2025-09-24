import 'package:flutter/material.dart';
import 'package:mvvvm_project/res/color.dart';

class RoundButton extends StatelessWidget {
  final String title;
  final bool loading;
  final VoidCallback onPress;
  final double width;
  final double height;
  final double borderRadius;
  final Color color;
  final Color textColor;
  final Color loadingColor;

  const RoundButton({
    super.key,
    required this.title,
    this.loading = false,
    required this.onPress,
    this.width = 200,
    this.height = 45,
    this.borderRadius = 25,
    this.color = AppColors.primaryColor, // Default to primary color
    this.textColor = Colors.white,      // Default text color
    this.loadingColor = Colors.white,   // Default loading indicator color
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: loading ? null : onPress,
      borderRadius: BorderRadius.circular(borderRadius),
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: loading ? color.withOpacity(0.7) : color,
          borderRadius: BorderRadius.circular(borderRadius),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Center(
          child: loading
              ? SizedBox(
            height: 22,
            width: 22,
            child: CircularProgressIndicator(
              color: loadingColor,
              strokeWidth: 3,
            ),
          )
              : Text(
            title,
            style: TextStyle(
              color: textColor,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}