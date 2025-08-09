/// JIN-UI-01 尺寸系统
/// 
/// 提供完整的企业级尺寸规范，确保一致的视觉层次
class JinDimensions {
  JinDimensions._();

  // ============= 基础单位 =============
  
  /// 基础间距单位 (8px)
  static const double unit = 8.0;
  
  // ============= 间距系统 =============
  
  /// 微小间距 (4px)
  static const double spacingXs = unit * 0.5;
  
  /// 小间距 (8px)
  static const double spacingS = unit;
  
  /// 中间距 (16px)
  static const double spacingM = unit * 2;
  
  /// 大间距 (24px)
  static const double spacingL = unit * 3;
  
  /// 超大间距 (32px)
  static const double spacingXl = unit * 4;
  
  /// 巨大间距 (48px)
  static const double spacingXxl = unit * 6;
  
  /// 超巨大间距 (64px)
  static const double spacingXxxl = unit * 8;
  
  // ============= 内边距 =============
  
  /// 微小内边距
  static const double paddingXs = spacingXs;
  
  /// 小内边距
  static const double paddingS = spacingS;
  
  /// 中内边距
  static const double paddingM = spacingM;
  
  /// 大内边距
  static const double paddingL = spacingL;
  
  /// 超大内边距
  static const double paddingXl = spacingXl;
  
  // ============= 外边距 =============
  
  /// 微小外边距
  static const double marginXs = spacingXs;
  
  /// 小外边距
  static const double marginS = spacingS;
  
  /// 中外边距
  static const double marginM = spacingM;
  
  /// 大外边距
  static const double marginL = spacingL;
  
  /// 超大外边距
  static const double marginXl = spacingXl;
  
  // ============= 圆角半径 =============
  
  /// 无圆角
  static const double radiusNone = 0.0;
  
  /// 微小圆角 (4px)
  static const double radiusXs = 4.0;
  
  /// 小圆角 (8px)
  static const double radiusS = 8.0;
  
  /// 中圆角 (12px)
  static const double radiusM = 12.0;
  
  /// 大圆角 (16px)
  static const double radiusL = 16.0;
  
  /// 超大圆角 (24px)
  static const double radiusXl = 24.0;
  
  /// 圆形 (50% / 很大的值)
  static const double radiusCircle = 1000.0;
  
  // ============= 高度规范 =============
  
  /// 按钮高度
  static const double buttonHeight = 48.0;
  
  /// 小按钮高度
  static const double buttonHeightSmall = 32.0;
  
  /// 大按钮高度
  static const double buttonHeightLarge = 56.0;
  
  /// 输入框高度
  static const double inputHeight = 48.0;
  
  /// 卡片最小高度
  static const double cardMinHeight = 80.0;
  
  /// App Bar 高度
  static const double appBarHeight = 56.0;
  
  /// 底部导航栏高度
  static const double bottomNavHeight = 80.0;
  
  /// 标签栏高度
  static const double tabHeight = 48.0;
  
  /// 列表项高度
  static const double listItemHeight = 56.0;
  
  /// 列表项高度 - 小
  static const double listItemHeightSmall = 40.0;
  
  /// 列表项高度 - 大
  static const double listItemHeightLarge = 72.0;
  
  // ============= 宽度规范 =============
  
  /// 侧边栏宽度
  static const double sidebarWidth = 280.0;
  
  /// 侧边栏宽度 - 折叠
  static const double sidebarWidthCollapsed = 72.0;
  
  /// 抽屉宽度
  static const double drawerWidth = 304.0;
  
  /// 对话框宽度
  static const double dialogWidth = 400.0;
  
  /// 对话框最大宽度
  static const double dialogMaxWidth = 560.0;
  
  /// 底部弹窗最大高度比例
  static const double bottomSheetMaxHeightRatio = 0.9;
  
  // ============= 图标尺寸 =============
  
  /// 微小图标 (12px)
  static const double iconXs = 12.0;
  
  /// 小图标 (16px)
  static const double iconS = 16.0;
  
  /// 中图标 (24px)
  static const double iconM = 24.0;
  
  /// 大图标 (32px)
  static const double iconL = 32.0;
  
  /// 超大图标 (48px)
  static const double iconXl = 48.0;
  
  /// 巨大图标 (64px)
  static const double iconXxl = 64.0;
  
  // ============= 头像尺寸 =============
  
  /// 小头像 (32px)
  static const double avatarSmall = 32.0;
  
  /// 中头像 (48px)
  static const double avatarMedium = 48.0;
  
  /// 大头像 (64px)
  static const double avatarLarge = 64.0;
  
  /// 超大头像 (96px)
  static const double avatarXLarge = 96.0;
  
  // ============= 阴影和海拔 =============
  
  /// 无阴影
  static const double elevationNone = 0.0;
  
  /// 微小阴影
  static const double elevationXs = 1.0;
  
  /// 小阴影
  static const double elevationS = 2.0;
  
  /// 中阴影
  static const double elevationM = 4.0;
  
  /// 大阴影
  static const double elevationL = 8.0;
  
  /// 超大阴影
  static const double elevationXl = 12.0;
  
  /// 巨大阴影
  static const double elevationXxl = 16.0;
  
  // ============= 线条宽度 =============
  
  /// 细线 (1px)
  static const double borderThin = 1.0;
  
  /// 中线 (2px)
  static const double borderMedium = 2.0;
  
  /// 粗线 (4px)
  static const double borderThick = 4.0;
  
  // ============= 动画时长 =============
  
  /// 快速动画 (150ms)
  static const Duration durationFast = Duration(milliseconds: 150);
  
  /// 中速动画 (300ms)
  static const Duration durationMedium = Duration(milliseconds: 300);
  
  /// 慢速动画 (500ms)
  static const Duration durationSlow = Duration(milliseconds: 500);
  
  /// 页面转场动画 (250ms)
  static const Duration durationPageTransition = Duration(milliseconds: 250);
  
  // ============= 断点 =============
  
  /// 手机端断点
  static const double breakpointMobile = 600.0;
  
  /// 平板端断点
  static const double breakpointTablet = 1024.0;
  
  /// 桌面端断点
  static const double breakpointDesktop = 1440.0;
  
  // ============= 最大宽度 =============
  
  /// 内容最大宽度
  static const double maxContentWidth = 1200.0;
  
  /// 卡片最大宽度
  static const double maxCardWidth = 400.0;
  
  /// 表单最大宽度
  static const double maxFormWidth = 600.0;
  
  // ============= 工具方法 =============
  
  /// 获取响应式间距
  static double getResponsiveSpacing(double screenWidth) {
    if (screenWidth < breakpointMobile) {
      return spacingM;
    } else if (screenWidth < breakpointTablet) {
      return spacingL;
    } else {
      return spacingXl;
    }
  }
  
  /// 获取响应式圆角
  static double getResponsiveRadius(double screenWidth) {
    if (screenWidth < breakpointMobile) {
      return radiusS;
    } else {
      return radiusM;
    }
  }
  
  /// 获取响应式图标大小
  static double getResponsiveIconSize(double screenWidth) {
    if (screenWidth < breakpointMobile) {
      return iconM;
    } else {
      return iconL;
    }
  }
} 