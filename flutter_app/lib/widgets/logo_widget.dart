import 'package:flutter/material.dart';

class LogoWidget extends StatelessWidget {
  final double size;
  final double iconSize;
  final double borderRadius;
  final double borderWidth;
  final Color borderColor;
  final Color iconColor;

  const LogoWidget({
    super.key,
    this.size = 56,
    this.iconSize = 28,
    this.borderRadius = 12,
    this.borderWidth = 2,
    this.borderColor = Colors.black,
    this.iconColor = Colors.black,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(
          color: borderColor,
          width: borderWidth,
        ),
      ),
      child: Center(
        child: Icon(
          Icons.pets,
          size: iconSize,
          color: iconColor,
        ),
      ),
    );
  }
}
