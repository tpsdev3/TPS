import 'package:flutter/material.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.onPressed,
    required this.text,
    this.fitWidth = false,
    this.padding,
    this.backgroundColor,
    this.textColor,
  });

  final VoidCallback? onPressed;
  final String text;
  final bool fitWidth;
  final EdgeInsets? padding;
  final Color? backgroundColor;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    // final padding = this.padding ?? CoastPadding.vertical(16.0);
    // final bgColor = backgroundColor ?? context.theme.colorScheme.primary;
    // final textColor = this.textColor ?? Colors.white;

    return SizedBox(
      width: fitWidth ? double.maxFinite : null,
      height: 49,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: const Color(0xFF4D61FC),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(7.0),
          ),
          padding: padding,
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: textColor,
          ),
        ),
      ),
    );
  }
}
