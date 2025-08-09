import 'package:flutter/material.dart';
import '../../../theme/jin_theme.dart';
import '../../../theme/colors.dart';
import '../../../theme/dimensions.dart';
import '../../../theme/typography.dart';

/// JIN-UI-01 企业级按钮组件
class JinButton extends StatelessWidget {
  const JinButton({
    Key? key,
    required this.text,
    required this.onPressed,
    this.type = JinButtonType.primary,
    this.size = JinButtonSize.medium,
    this.icon,
    this.loading = false,
    this.disabled = false,
    this.width,
    this.height,
  }) : super(key: key);

  final String text;
  final VoidCallback? onPressed;
  final JinButtonType type;
  final JinButtonSize size;
  final IconData? icon;
  final bool loading;
  final bool disabled;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height ?? _getHeight(),
      child: _buildButton(context),
    );
  }

  Widget _buildButton(BuildContext context) {
    switch (type) {
      case JinButtonType.primary:
        return ElevatedButton(
          onPressed: _getOnPressed(),
          child: _buildContent(),
        );
      case JinButtonType.secondary:
        return OutlinedButton(
          onPressed: _getOnPressed(),
          child: _buildContent(),
        );
      case JinButtonType.text:
        return TextButton(
          onPressed: _getOnPressed(),
          child: _buildContent(),
        );
    }
  }

  VoidCallback? _getOnPressed() {
    if (disabled || loading) return null;
    return onPressed;
  }

  Widget _buildContent() {
    if (loading) {
      return SizedBox(
        width: 20,
        height: 20,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(
            type == JinButtonType.primary ? JinColors.white : JinColors.primary,
          ),
        ),
      );
    }

    List<Widget> children = [];
    
    if (icon != null) {
      children.add(Icon(icon, size: _getIconSize()));
      children.add(const SizedBox(width: JinDimensions.spacingS));
    }
    
    children.add(Text(text));

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: children,
    );
  }

  double _getHeight() {
    switch (size) {
      case JinButtonSize.small:
        return JinDimensions.buttonHeightSmall;
      case JinButtonSize.medium:
        return JinDimensions.buttonHeight;
      case JinButtonSize.large:
        return JinDimensions.buttonHeightLarge;
    }
  }

  double _getIconSize() {
    switch (size) {
      case JinButtonSize.small:
        return JinDimensions.iconS;
      case JinButtonSize.medium:
        return JinDimensions.iconM;
      case JinButtonSize.large:
        return JinDimensions.iconL;
    }
  }
}

/// 按钮类型
enum JinButtonType {
  primary,
  secondary,
  text,
}

/// 按钮尺寸
enum JinButtonSize {
  small,
  medium,
  large,
} 