import 'package:flutter/material.dart';
import '../../../theme/jin_theme.dart';
import '../../../theme/colors.dart';
import '../../../theme/dimensions.dart';

/// JIN-UI-01 企业级卡片组件
/// 
/// 提供多种样式的卡片容器，支持渐变、阴影、圆角等效果
class JinCard extends StatelessWidget {
  const JinCard({
    Key? key,
    required this.child,
    this.width,
    this.height,
    this.padding,
    this.margin,
    this.backgroundColor,
    this.gradient,
    this.elevation,
    this.borderRadius,
    this.border,
    this.onTap,
    this.clipBehavior = Clip.antiAlias,
    this.shadowColor,
  }) : super(key: key);

  /// 卡片内容
  final Widget child;
  
  /// 卡片宽度
  final double? width;
  
  /// 卡片高度
  final double? height;
  
  /// 内边距
  final EdgeInsetsGeometry? padding;
  
  /// 外边距
  final EdgeInsetsGeometry? margin;
  
  /// 背景色
  final Color? backgroundColor;
  
  /// 渐变背景
  final Gradient? gradient;
  
  /// 海拔高度
  final double? elevation;
  
  /// 圆角半径
  final BorderRadius? borderRadius;
  
  /// 边框
  final BoxBorder? border;
  
  /// 点击回调
  final VoidCallback? onTap;
  
  /// 裁剪行为
  final Clip clipBehavior;
  
  /// 阴影颜色
  final Color? shadowColor;

  @override
  Widget build(BuildContext context) {
    final theme = JinTheme.of(context);
    final isDark = JinTheme.isDark(context);
    
    final effectiveBackgroundColor = backgroundColor ?? 
        (isDark ? JinColors.surfaceDark : JinColors.surface);
    final effectiveElevation = elevation ?? JinDimensions.elevationM;
    final effectiveBorderRadius = borderRadius ?? 
        BorderRadius.circular(JinDimensions.radiusL);
    final effectiveShadowColor = shadowColor ?? 
        (isDark ? JinColors.shadowDark : JinColors.shadow);

    Widget cardContent = Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: gradient == null ? effectiveBackgroundColor : null,
        gradient: gradient,
        borderRadius: effectiveBorderRadius,
        border: border,
        boxShadow: effectiveElevation > 0 ? [
          BoxShadow(
            color: effectiveShadowColor,
            blurRadius: effectiveElevation * 2,
            offset: Offset(0, effectiveElevation),
          ),
        ] : null,
      ),
      child: ClipRRect(
        borderRadius: effectiveBorderRadius,
        clipBehavior: clipBehavior,
        child: Padding(
          padding: padding ?? const EdgeInsets.all(JinDimensions.paddingM),
          child: child,
        ),
      ),
    );

    if (onTap != null) {
      cardContent = Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: effectiveBorderRadius,
          onTap: onTap,
          child: cardContent,
        ),
      );
    }

    return Container(
      margin: margin,
      child: cardContent,
    );
  }
}

/// 渐变卡片
class JinGradientCard extends StatelessWidget {
  const JinGradientCard({
    Key? key,
    required this.child,
    required this.gradient,
    this.width,
    this.height,
    this.padding,
    this.margin,
    this.borderRadius,
    this.onTap,
  }) : super(key: key);

  final Widget child;
  final Gradient gradient;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final BorderRadius? borderRadius;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return JinCard(
      width: width,
      height: height,
      padding: padding,
      margin: margin,
      gradient: gradient,
      borderRadius: borderRadius,
      onTap: onTap,
      elevation: JinDimensions.elevationL,
      child: child,
    );
  }
}

/// 玻璃质感卡片
class JinGlassCard extends StatelessWidget {
  const JinGlassCard({
    Key? key,
    required this.child,
    this.width,
    this.height,
    this.padding,
    this.margin,
    this.borderRadius,
    this.onTap,
    this.blurOpacity = 0.1,
  }) : super(key: key);

  final Widget child;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final BorderRadius? borderRadius;
  final VoidCallback? onTap;
  final double blurOpacity;

  @override
  Widget build(BuildContext context) {
    return JinCard(
      width: width,
      height: height,
      padding: padding,
      margin: margin,
      backgroundColor: JinColors.white.withOpacity(blurOpacity),
      borderRadius: borderRadius,
      onTap: onTap,
      elevation: JinDimensions.elevationXl,
      border: Border.all(
        color: JinColors.white.withOpacity(0.2),
        width: JinDimensions.borderThin,
      ),
      child: child,
    );
  }
}

/// 信息卡片（带状态色）
class JinInfoCard extends StatelessWidget {
  const JinInfoCard({
    Key? key,
    required this.child,
    this.type = JinCardType.info,
    this.width,
    this.height,
    this.padding,
    this.margin,
    this.borderRadius,
    this.onTap,
  }) : super(key: key);

  final Widget child;
  final JinCardType type;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final BorderRadius? borderRadius;
  final VoidCallback? onTap;

  Color get _getTypeColor {
    switch (type) {
      case JinCardType.success:
        return JinColors.success;
      case JinCardType.warning:
        return JinColors.warning;
      case JinCardType.error:
        return JinColors.error;
      case JinCardType.info:
      default:
        return JinColors.info;
    }
  }

  @override
  Widget build(BuildContext context) {
    final typeColor = _getTypeColor;
    
    return JinCard(
      width: width,
      height: height,
      padding: padding,
      margin: margin,
      borderRadius: borderRadius,
      onTap: onTap,
      border: Border.all(
        color: typeColor,
        width: JinDimensions.borderMedium,
      ),
      child: child,
    );
  }
}

/// 卡片类型枚举
enum JinCardType {
  info,
  success,
  warning,
  error,
} 