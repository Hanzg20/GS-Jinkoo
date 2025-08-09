import 'package:flutter/material.dart';

/// JIN-UI-01 颜色系统
/// 
/// 提供完整的企业级颜色调色板，支持亮色和暗色主题
class JinColors {
  JinColors._();

  // ============= 主要颜色 =============
  
  /// 主色调 - 企业紫
  static const Color primary = Color(0xFF7C5C9E);
  static const Color primaryLight = Color(0xFF9D7DBF);
  static const Color primaryDark = Color(0xFF5B4177);
  
  /// 辅助色 - 亮紫色
  static const Color secondary = Color(0xFFF2E8FF);
  static const Color secondaryLight = Color(0xFFF8F2FF);
  static const Color secondaryDark = Color(0xFFE6D4FF);
  
  // ============= 强调色 =============
  
  /// 橙色强调色
  static const Color accent = Color(0xFFFF6B35);
  static const Color accentLight = Color(0xFFFF8A5B);
  static const Color accentDark = Color(0xFFE55A2B);
  
  /// 成功色
  static const Color success = Color(0xFF4CAF50);
  static const Color successLight = Color(0xFF6BC16E);
  static const Color successDark = Color(0xFF388E3C);
  
  /// 警告色
  static const Color warning = Color(0xFFFFC107);
  static const Color warningLight = Color(0xFFFFCD38);
  static const Color warningDark = Color(0xFFF57F17);
  
  /// 错误色
  static const Color error = Color(0xFFF44336);
  static const Color errorLight = Color(0xFFE57373);
  static const Color errorDark = Color(0xFFD32F2F);
  
  /// 信息色
  static const Color info = Color(0xFF2196F3);
  static const Color infoLight = Color(0xFF64B5F6);
  static const Color infoDark = Color(0xFF1976D2);
  
  // ============= 中性色 =============
  
  /// 背景色
  static const Color background = Color(0xFFF2F3F8);
  static const Color backgroundDark = Color(0xFF121212);
  
  /// 表面色
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceDark = Color(0xFF1E1E1E);
  
  /// 白色系
  static const Color white = Color(0xFFFFFFFF);
  static const Color nearlyWhite = Color(0xFFFEFEFE);
  static const Color offWhite = Color(0xFFF8F9FA);
  
  /// 黑色系
  static const Color black = Color(0xFF000000);
  static const Color nearlyBlack = Color(0xFF213333);
  static const Color darkText = Color(0xFF253840);
  static const Color darkerText = Color(0xFF17262A);
  
  /// 灰色系
  static const Color grey50 = Color(0xFFFAFAFA);
  static const Color grey100 = Color(0xFFF5F5F5);
  static const Color grey200 = Color(0xFFEEEEEE);
  static const Color grey300 = Color(0xFFE0E0E0);
  static const Color grey400 = Color(0xFFBDBDBD);
  static const Color grey500 = Color(0xFF9E9E9E);
  static const Color grey600 = Color(0xFF757575);
  static const Color grey700 = Color(0xFF616161);
  static const Color grey800 = Color(0xFF424242);
  static const Color grey900 = Color(0xFF212121);
  
  /// 文本色
  static const Color lightText = Color(0xFF4A6572);
  static const Color mediumText = Color(0xFF3A5160);
  static const Color darkGrey = Color(0xFF313A44);
  static const Color deactivatedText = Color(0xFF767676);
  
  // ============= 功能色 =============
  
  /// 分割线
  static const Color divider = Color(0xFFE1E1E1);
  static const Color dividerDark = Color(0xFF404040);
  
  /// 禁用色
  static const Color disabled = Color(0xFFBDBDBD);
  static const Color disabledDark = Color(0xFF484848);
  
  /// 阴影色
  static const Color shadow = Color(0x1A000000);
  static const Color shadowDark = Color(0x33000000);
  
  /// 遮罩色
  static const Color overlay = Color(0x66000000);
  static const Color overlayLight = Color(0x33000000);
  
  // ============= 渐变色 =============
  
  /// 主要渐变
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, primaryLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  /// 强调渐变
  static const LinearGradient accentGradient = LinearGradient(
    colors: [accent, accentLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  /// 成功渐变
  static const LinearGradient successGradient = LinearGradient(
    colors: [success, successLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  // ============= 透明度变体 =============
  
  /// 获取颜色的透明度变体
  static Color withOpacity(Color color, double opacity) {
    return color.withOpacity(opacity);
  }
  
  /// 主色调透明度变体
  static Color get primaryWithOpacity10 => primary.withOpacity(0.1);
  static Color get primaryWithOpacity20 => primary.withOpacity(0.2);
  static Color get primaryWithOpacity30 => primary.withOpacity(0.3);
  static Color get primaryWithOpacity50 => primary.withOpacity(0.5);
  static Color get primaryWithOpacity70 => primary.withOpacity(0.7);
  
  // ============= 主题适配 =============
  
  /// 获取基于主题的颜色
  static Color getThemeColor(BuildContext context, Color lightColor, Color darkColor) {
    return Theme.of(context).brightness == Brightness.dark ? darkColor : lightColor;
  }
  
  /// 获取基于主题的文本颜色
  static Color getTextColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark ? white : darkText;
  }
  
  /// 获取基于主题的背景颜色
  static Color getBackgroundColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark ? backgroundDark : background;
  }
} 