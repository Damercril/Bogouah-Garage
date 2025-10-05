import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class GradientButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color? color;
  final double height;
  final double? width;
  final bool isLoading;
  final IconData? icon;
  final double borderRadius;
  final EdgeInsets? padding;
  final bool useGradient;
  final bool isOutlined;
  final Color? textColor;
  final double elevation;
  final bool fullWidth;
  final TextStyle? textStyle;
  
  const GradientButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.color,
    this.height = 56,
    this.width,
    this.isLoading = false,
    this.icon,
    this.borderRadius = 16,
    this.padding,
    this.useGradient = false,
    this.isOutlined = false,
    this.textColor,
    this.elevation = 2,
    this.fullWidth = false,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    final Color buttonColor = color ?? AppColors.primary;
    final Color actualTextColor = textColor ?? (isOutlined ? buttonColor : Colors.white);
    final double actualElevation = isOutlined ? 0 : elevation;
    
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: isLoading ? null : onPressed,
        borderRadius: BorderRadius.circular(borderRadius),
        splashColor: buttonColor.withOpacity(0.1),
        highlightColor: buttonColor.withOpacity(0.05),
        child: Ink(
          height: height,
          width: fullWidth ? double.infinity : width,
          padding: padding ?? const EdgeInsets.symmetric(horizontal: 24),
          decoration: BoxDecoration(
            gradient: useGradient && !isOutlined
              ? LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppColors.gradientStart, AppColors.gradientEnd],
                )
              : null,
            color: isOutlined || useGradient ? null : buttonColor,
            borderRadius: BorderRadius.circular(borderRadius),
            border: isOutlined
              ? Border.all(color: buttonColor, width: 2)
              : null,
            boxShadow: actualElevation > 0 ? [
              BoxShadow(
                color: buttonColor.withOpacity(0.3),
                blurRadius: actualElevation * 4,
                offset: Offset(0, actualElevation),
                spreadRadius: actualElevation * 0.2,
              ),
            ] : null,
          ),
          child: Center(
            child: isLoading
                ? SizedBox(
                    height: 24,
                    width: 24,
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(actualTextColor),
                      strokeWidth: 2,
                    ),
                  )
                : Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (icon != null) ...[                      
                        Icon(
                          icon,
                          color: actualTextColor,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                      ],
                      Text(
                        text,
                        style: textStyle ?? TextStyle(
                          color: actualTextColor,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

