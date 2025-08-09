import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'colors.dart';
import 'typography.dart';
import 'dimensions.dart';

/// JIN-UI-01 主题系统
/// 
/// 企业级主题配置，提供亮色和暗色主题支持
class JinTheme {
  JinTheme._();

  // ============= 亮色主题 =============
  
  static ThemeData get lightTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    
    // 颜色方案
    colorScheme: ColorScheme.fromSeed(
      seedColor: JinColors.primary,
      brightness: Brightness.light,
      primary: JinColors.primary,
      onPrimary: JinColors.white,
      secondary: JinColors.secondary,
      onSecondary: JinColors.darkText,
      error: JinColors.error,
      onError: JinColors.white,
      surface: JinColors.surface,
      onSurface: JinColors.darkText,
      background: JinColors.background,
      onBackground: JinColors.darkText,
    ),
    
    // 脚手架背景
    scaffoldBackgroundColor: JinColors.background,
    
    // 字体主题
    fontFamily: JinTypography.fontFamily,
    textTheme: JinTypography.material3TextTheme,
    
    // AppBar 主题
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: JinDimensions.elevationNone,
      scrolledUnderElevation: JinDimensions.elevationS,
      titleTextStyle: JinTypography.headline4,
      iconTheme: IconThemeData(color: JinColors.darkerText),
      systemOverlayStyle: SystemUiOverlayStyle.dark,
    ),
    
    // 卡片主题
    cardTheme: CardThemeData(
      color: JinColors.surface,
      elevation: JinDimensions.elevationM,
      shadowColor: JinColors.shadow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(JinDimensions.radiusL),
      ),
      margin: const EdgeInsets.all(JinDimensions.marginS),
    ),
    
    // 按钮主题
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: JinColors.primary,
        foregroundColor: JinColors.white,
        elevation: JinDimensions.elevationM,
        shadowColor: JinColors.primaryWithOpacity30,
        textStyle: JinTypography.button,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(JinDimensions.radiusL),
        ),
        minimumSize: const Size(double.infinity, JinDimensions.buttonHeight),
        padding: const EdgeInsets.symmetric(
          horizontal: JinDimensions.paddingL,
          vertical: JinDimensions.paddingM,
        ),
      ),
    ),
    
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: JinColors.primary,
        textStyle: JinTypography.button,
        side: const BorderSide(color: JinColors.primary, width: JinDimensions.borderMedium),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(JinDimensions.radiusL),
        ),
        minimumSize: const Size(double.infinity, JinDimensions.buttonHeight),
        padding: const EdgeInsets.symmetric(
          horizontal: JinDimensions.paddingL,
          vertical: JinDimensions.paddingM,
        ),
      ),
    ),
    
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: JinColors.primary,
        textStyle: JinTypography.button,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(JinDimensions.radiusL),
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: JinDimensions.paddingL,
          vertical: JinDimensions.paddingM,
        ),
      ),
    ),
    
    // FloatingActionButton 主题
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: JinColors.primary,
      foregroundColor: JinColors.white,
      elevation: JinDimensions.elevationM,
      focusElevation: JinDimensions.elevationL,
      hoverElevation: JinDimensions.elevationL,
      highlightElevation: JinDimensions.elevationXl,
      shape: CircleBorder(),
    ),
    
    // 输入框主题
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: JinColors.surface,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(JinDimensions.radiusM),
        borderSide: const BorderSide(color: JinColors.grey300),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(JinDimensions.radiusM),
        borderSide: const BorderSide(color: JinColors.grey300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(JinDimensions.radiusM),
        borderSide: const BorderSide(color: JinColors.primary, width: JinDimensions.borderMedium),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(JinDimensions.radiusM),
        borderSide: const BorderSide(color: JinColors.error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(JinDimensions.radiusM),
        borderSide: const BorderSide(color: JinColors.error, width: JinDimensions.borderMedium),
      ),
      labelStyle: JinTypography.bodyMedium,
      hintStyle: JinTypography.withColor(JinTypography.bodyMedium, JinColors.deactivatedText),
      contentPadding: const EdgeInsets.all(JinDimensions.paddingM),
    ),
    
    // 列表瓦片主题
    listTileTheme: const ListTileThemeData(
      contentPadding: EdgeInsets.symmetric(
        horizontal: JinDimensions.paddingM,
        vertical: JinDimensions.paddingS,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(JinDimensions.radiusM)),
      ),
    ),
    
    // 对话框主题
    dialogTheme: DialogThemeData(
      backgroundColor: JinColors.surface,
      elevation: JinDimensions.elevationXl,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(JinDimensions.radiusXl),
      ),
      titleTextStyle: JinTypography.headline4,
      contentTextStyle: JinTypography.bodyMedium,
    ),
    
    // 底部导航栏主题
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: JinColors.surface,
      selectedItemColor: JinColors.primary,
      unselectedItemColor: JinColors.deactivatedText,
      elevation: JinDimensions.elevationM,
      type: BottomNavigationBarType.fixed,
      selectedLabelStyle: JinTypography.caption,
      unselectedLabelStyle: JinTypography.caption,
    ),
    
    // 抽屉主题
    drawerTheme: const DrawerThemeData(
      backgroundColor: JinColors.surface,
      elevation: JinDimensions.elevationL,
      width: JinDimensions.drawerWidth,
    ),
    
    // 图标主题
    iconTheme: const IconThemeData(
      color: JinColors.darkText,
      size: JinDimensions.iconM,
    ),
    
    // 分割线主题
    dividerTheme: const DividerThemeData(
      color: JinColors.divider,
      thickness: JinDimensions.borderThin,
      space: JinDimensions.spacingM,
    ),
  );
  
  // ============= 暗色主题 =============
  
  static ThemeData get darkTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    
    // 颜色方案
    colorScheme: ColorScheme.fromSeed(
      seedColor: JinColors.primary,
      brightness: Brightness.dark,
      primary: JinColors.primaryLight,
      onPrimary: JinColors.black,
      secondary: JinColors.secondaryDark,
      onSecondary: JinColors.white,
      error: JinColors.errorLight,
      onError: JinColors.black,
      surface: JinColors.surfaceDark,
      onSurface: JinColors.white,
      background: JinColors.backgroundDark,
      onBackground: JinColors.white,
    ),
    
    // 脚手架背景
    scaffoldBackgroundColor: JinColors.backgroundDark,
    
    // 字体主题
    fontFamily: JinTypography.fontFamily,
    textTheme: _getDarkTextTheme(),
    
    // AppBar 主题
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: JinDimensions.elevationNone,
      scrolledUnderElevation: JinDimensions.elevationS,
      titleTextStyle: TextStyle(
        fontFamily: JinTypography.fontFamily,
        fontWeight: FontWeight.w600,
        fontSize: 18,
        color: JinColors.white,
      ),
      iconTheme: IconThemeData(color: JinColors.white),
      systemOverlayStyle: SystemUiOverlayStyle.light,
    ),
    
    // 其他组件主题类似，但使用暗色变体...
  );
  
  // ============= 工具方法 =============
  
  /// 获取暗色主题的文本主题
  static TextTheme _getDarkTextTheme() {
    return JinTypography.material3TextTheme.copyWith(
      displayLarge: JinTypography.withColor(JinTypography.headline1, JinColors.white),
      displayMedium: JinTypography.withColor(JinTypography.headline2, JinColors.white),
      displaySmall: JinTypography.withColor(JinTypography.headline3, JinColors.white),
      headlineLarge: JinTypography.withColor(JinTypography.headline2, JinColors.white),
      headlineMedium: JinTypography.withColor(JinTypography.headline3, JinColors.white),
      headlineSmall: JinTypography.withColor(JinTypography.headline4, JinColors.white),
      titleLarge: JinTypography.withColor(JinTypography.headline4, JinColors.white),
      titleMedium: JinTypography.withColor(JinTypography.headline5, JinColors.white),
      titleSmall: JinTypography.withColor(JinTypography.headline6, JinColors.white),
      bodyLarge: JinTypography.withColor(JinTypography.bodyLarge, JinColors.white),
      bodyMedium: JinTypography.withColor(JinTypography.bodyMedium, JinColors.white),
      bodySmall: JinTypography.withColor(JinTypography.bodySmall, JinColors.white),
    );
  }
  
  /// 根据上下文获取当前主题
  static ThemeData of(BuildContext context) {
    return Theme.of(context);
  }
  
  /// 检查是否为暗色主题
  static bool isDark(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark;
  }
  
  /// 获取主色调
  static Color getPrimaryColor(BuildContext context) {
    return Theme.of(context).colorScheme.primary;
  }
  
  /// 获取背景色
  static Color getBackgroundColor(BuildContext context) {
    return Theme.of(context).scaffoldBackgroundColor;
  }
  
  /// 获取表面色
  static Color getSurfaceColor(BuildContext context) {
    return Theme.of(context).colorScheme.surface;
  }
  
  /// 获取文本色
  static Color getTextColor(BuildContext context) {
    return Theme.of(context).colorScheme.onSurface;
  }
} 