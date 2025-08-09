import 'package:flutter/material.dart';
import 'colors.dart';

/// JIN-UI-01 字体系统
/// 
/// 提供完整的企业级字体样式，支持多层次的文本层级
class JinTypography {
  JinTypography._();

  /// 字体家族
  static const String fontFamily = 'WorkSans';
  
  // ============= 标题样式 =============
  
  /// 超大标题 - H1
  static const TextStyle headline1 = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w700,
    fontSize: 32,
    letterSpacing: -0.5,
    height: 1.2,
    color: JinColors.darkerText,
  );
  
  /// 大标题 - H2
  static const TextStyle headline2 = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w700,
    fontSize: 24,
    letterSpacing: -0.25,
    height: 1.25,
    color: JinColors.darkerText,
  );
  
  /// 中标题 - H3
  static const TextStyle headline3 = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w600,
    fontSize: 20,
    letterSpacing: 0,
    height: 1.3,
    color: JinColors.darkerText,
  );
  
  /// 小标题 - H4
  static const TextStyle headline4 = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w600,
    fontSize: 18,
    letterSpacing: 0.25,
    height: 1.35,
    color: JinColors.darkerText,
  );
  
  /// 微小标题 - H5
  static const TextStyle headline5 = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w600,
    fontSize: 16,
    letterSpacing: 0.5,
    height: 1.4,
    color: JinColors.darkerText,
  );
  
  /// 最小标题 - H6
  static const TextStyle headline6 = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w500,
    fontSize: 14,
    letterSpacing: 0.75,
    height: 1.45,
    color: JinColors.darkerText,
  );
  
  // ============= 正文样式 =============
  
  /// 大正文
  static const TextStyle bodyLarge = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w400,
    fontSize: 16,
    letterSpacing: 0.5,
    height: 1.5,
    color: JinColors.darkText,
  );
  
  /// 中正文
  static const TextStyle bodyMedium = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w400,
    fontSize: 14,
    letterSpacing: 0.25,
    height: 1.43,
    color: JinColors.darkText,
  );
  
  /// 小正文
  static const TextStyle bodySmall = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w400,
    fontSize: 12,
    letterSpacing: 0.4,
    height: 1.33,
    color: JinColors.lightText,
  );
  
  // ============= 标签样式 =============
  
  /// 大标签
  static const TextStyle labelLarge = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w500,
    fontSize: 14,
    letterSpacing: 1.25,
    height: 1.43,
    color: JinColors.darkText,
  );
  
  /// 中标签
  static const TextStyle labelMedium = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w500,
    fontSize: 12,
    letterSpacing: 1.5,
    height: 1.33,
    color: JinColors.darkText,
  );
  
  /// 小标签
  static const TextStyle labelSmall = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w500,
    fontSize: 10,
    letterSpacing: 1.5,
    height: 1.2,
    color: JinColors.lightText,
  );
  
  // ============= 特殊样式 =============
  
  /// 按钮文本
  static const TextStyle button = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w600,
    fontSize: 14,
    letterSpacing: 1.25,
    height: 1.0,
    color: JinColors.white,
  );
  
  /// 导航标签
  static const TextStyle navigation = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w500,
    fontSize: 12,
    letterSpacing: 0.5,
    height: 1.0,
    color: JinColors.lightText,
  );
  
  /// 提示文本
  static const TextStyle caption = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w400,
    fontSize: 12,
    letterSpacing: 0.4,
    height: 1.33,
    color: JinColors.deactivatedText,
  );
  
  /// 过度文本
  static const TextStyle overline = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w400,
    fontSize: 10,
    letterSpacing: 1.5,
    height: 1.0,
    color: JinColors.lightText,
  );
  
  // ============= 数字样式 =============
  
  /// 大数字
  static const TextStyle numberLarge = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w700,
    fontSize: 36,
    letterSpacing: -0.5,
    height: 1.0,
    color: JinColors.primary,
  );
  
  /// 中数字
  static const TextStyle numberMedium = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w600,
    fontSize: 24,
    letterSpacing: 0,
    height: 1.0,
    color: JinColors.primary,
  );
  
  /// 小数字
  static const TextStyle numberSmall = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w500,
    fontSize: 16,
    letterSpacing: 0.5,
    height: 1.0,
    color: JinColors.primary,
  );
  
  // ============= 链接样式 =============
  
  /// 链接文本
  static const TextStyle link = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w500,
    fontSize: 14,
    letterSpacing: 0.25,
    height: 1.43,
    color: JinColors.primary,
    decoration: TextDecoration.underline,
  );
  
  // ============= 工具方法 =============
  
  /// 创建带颜色的文本样式
  static TextStyle withColor(TextStyle style, Color color) {
    return style.copyWith(color: color);
  }
  
  /// 创建带字重的文本样式
  static TextStyle withWeight(TextStyle style, FontWeight weight) {
    return style.copyWith(fontWeight: weight);
  }
  
  /// 创建带大小的文本样式
  static TextStyle withSize(TextStyle style, double size) {
    return style.copyWith(fontSize: size);
  }
  
  /// 获取Material Design 3文本主题
  static TextTheme get material3TextTheme => const TextTheme(
    displayLarge: headline1,
    displayMedium: headline2,
    displaySmall: headline3,
    headlineLarge: headline2,
    headlineMedium: headline3,
    headlineSmall: headline4,
    titleLarge: headline4,
    titleMedium: headline5,
    titleSmall: headline6,
    bodyLarge: bodyLarge,
    bodyMedium: bodyMedium,
    bodySmall: bodySmall,
    labelLarge: labelLarge,
    labelMedium: labelMedium,
    labelSmall: labelSmall,
  );
  
  /// 获取基于主题的文本样式
  static TextStyle getThemeStyle(BuildContext context, TextStyle style) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return style.copyWith(
      color: isDark ? JinColors.white : style.color,
    );
  }
} 