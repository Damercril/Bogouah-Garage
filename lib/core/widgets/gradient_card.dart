import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class GradientCard extends StatelessWidget {
  final Widget child;
  final Color? color;
  final double borderRadius;
  final EdgeInsets? padding;
  final VoidCallback? onTap;
  final double? height;
  final double? width;
  final bool useGradient;
  final Color? shadowColor;
  final double elevation;
  final bool isOutlined;
  final Color? borderColor;
  
  const GradientCard({
    super.key,
    required this.child,
    this.color,
    this.borderRadius = 20,
    this.padding,
    this.onTap,
    this.height,
    this.width,
    this.useGradient = false,
    this.shadowColor,
    this.elevation = 2,
    this.isOutlined = false,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    final Color cardColor = color ?? AppColors.primary;
    final Color cardShadowColor = shadowColor ?? cardColor.withOpacity(0.3);
    
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(borderRadius),
        splashColor: cardColor.withOpacity(0.1),
        highlightColor: cardColor.withOpacity(0.05),
        child: Ink(
          height: height,
          width: width,
          padding: padding ?? const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: useGradient 
              ? LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppColors.gradientStart, AppColors.gradientEnd],
                )
              : null,
            color: useGradient ? null : cardColor,
            borderRadius: BorderRadius.circular(borderRadius),
            border: isOutlined 
              ? Border.all(color: borderColor ?? cardColor.withOpacity(0.5), width: 1.5)
              : null,
            boxShadow: elevation > 0 ? [
              BoxShadow(
                color: cardShadowColor,
                blurRadius: elevation * 4,
                offset: Offset(0, elevation),
                spreadRadius: elevation * 0.2,
              ),
            ] : null,
          ),
          child: child,
        ),
      ),
    );
  }
}

class ElevatedCard extends StatelessWidget {
  final Widget child;
  final double borderRadius;
  final EdgeInsets? padding;
  final VoidCallback? onTap;
  final Color? color;
  final double elevation;
  
  const ElevatedCard({
    super.key,
    required this.child,
    this.borderRadius = 20,
    this.padding,
    this.onTap,
    this.color,
    this.elevation = 8,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color ?? Colors.white,
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: elevation * 2,
            offset: Offset(0, elevation),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(borderRadius),
          child: Padding(
            padding: padding ?? const EdgeInsets.all(20),
            child: child,
          ),
        ),
      ),
    );
  }
}
