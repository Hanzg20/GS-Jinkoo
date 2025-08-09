# JIN-UI-01 使用指南

## 🚀 **快速开始**

### **1. 添加依赖**

在您的 `pubspec.yaml` 文件中添加 JIN-UI-01 依赖：

```yaml
dependencies:
  jin_ui_01:
    path: ../JIN-UI-01  # 本地路径
    # 或者从 pub.dev (未来发布后)
    # jin_ui_01: ^1.0.0
```

### **2. 导入主题**

在您的 `main.dart` 中配置主题：

```dart
import 'package:flutter/material.dart';
import 'package:jin_ui_01/jin_ui_01.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Enterprise App',
      theme: JinTheme.lightTheme,
      darkTheme: JinTheme.darkTheme,
      themeMode: ThemeMode.system, // 跟随系统主题
      home: MyHomePage(),
    );
  }
}
```

## 🎨 **主题系统使用**

### **颜色使用**

```dart
import 'package:jin_ui_01/jin_ui_01.dart';

// 使用预定义颜色
Container(
  color: JinColors.primary,
  child: Text(
    'Hello World',
    style: TextStyle(color: JinColors.white),
  ),
)

// 使用渐变
Container(
  decoration: BoxDecoration(
    gradient: JinColors.primaryGradient,
    borderRadius: BorderRadius.circular(JinDimensions.radiusL),
  ),
)

// 响应式颜色（支持亮色/暗色主题）
Container(
  color: JinColors.getBackgroundColor(context),
  child: Text(
    'Adaptive Text',
    style: TextStyle(
      color: JinColors.getTextColor(context),
    ),
  ),
)
```

### **字体样式使用**

```dart
// 标题样式
Text('页面标题', style: JinTypography.headline2)
Text('卡片标题', style: JinTypography.headline4)

// 正文样式
Text('正文内容', style: JinTypography.bodyMedium)
Text('描述文字', style: JinTypography.bodySmall)

// 特殊样式
Text('按钮文字', style: JinTypography.button)
Text('数字显示', style: JinTypography.numberLarge)

// 自定义颜色
Text(
  '链接文字',
  style: JinTypography.withColor(
    JinTypography.bodyMedium,
    JinColors.primary,
  ),
)
```

### **尺寸规范使用**

```dart
// 间距
SizedBox(height: JinDimensions.spacingM)
Padding(padding: EdgeInsets.all(JinDimensions.paddingL))

// 圆角
BorderRadius.circular(JinDimensions.radiusL)

// 阴影
BoxShadow(
  blurRadius: JinDimensions.elevationM,
  color: JinColors.shadow,
)

// 响应式尺寸
final screenWidth = MediaQuery.of(context).size.width;
final spacing = JinDimensions.getResponsiveSpacing(screenWidth);
```

## 🧩 **组件使用指南**

### **按钮组件**

```dart
// 主要按钮
JinButton(
  text: '确定',
  onPressed: () => print('Pressed'),
  type: JinButtonType.primary,
)

// 次要按钮
JinButton(
  text: '取消',
  onPressed: () => print('Cancel'),
  type: JinButtonType.secondary,
)

// 带图标按钮
JinButton(
  text: '下载',
  icon: Icons.download,
  onPressed: () => print('Download'),
)

// 加载状态按钮
JinButton(
  text: '提交中...',
  loading: true,
  onPressed: null,
)

// 不同尺寸
JinButton(
  text: '小按钮',
  size: JinButtonSize.small,
  onPressed: () {},
)
```

### **卡片组件**

```dart
// 基础卡片
JinCard(
  child: Column(
    children: [
      Text('卡片标题', style: JinTypography.headline5),
      SizedBox(height: JinDimensions.spacingS),
      Text('卡片内容', style: JinTypography.bodyMedium),
    ],
  ),
)

// 可点击卡片
JinCard(
  onTap: () => print('Card tapped'),
  child: ListTile(
    leading: Icon(Icons.star),
    title: Text('点击卡片'),
    subtitle: Text('卡片描述'),
  ),
)

// 渐变卡片
JinGradientCard(
  gradient: JinColors.primaryGradient,
  child: Padding(
    padding: EdgeInsets.all(JinDimensions.paddingL),
    child: Column(
      children: [
        Text(
          '渐变卡片',
          style: JinTypography.withColor(
            JinTypography.headline4,
            JinColors.white,
          ),
        ),
      ],
    ),
  ),
)

// 玻璃质感卡片
JinGlassCard(
  blurOpacity: 0.15,
  child: Text('玻璃效果卡片'),
)

// 状态卡片
JinInfoCard(
  type: JinCardType.success,
  child: Row(
    children: [
      Icon(Icons.check_circle, color: JinColors.success),
      SizedBox(width: JinDimensions.spacingS),
      Text('操作成功'),
    ],
  ),
)
```

## 📱 **布局系统**

### **屏幕布局**

```dart
class MyPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: JinColors.getBackgroundColor(context),
      appBar: AppBar(
        title: Text('我的页面'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(JinDimensions.paddingM),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 页面内容
          ],
        ),
      ),
    );
  }
}
```

### **响应式布局**

```dart
class ResponsiveLayout extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < JinDimensions.breakpointMobile;
    final isTablet = screenWidth < JinDimensions.breakpointTablet;
    
    return Container(
      padding: EdgeInsets.all(
        JinDimensions.getResponsiveSpacing(screenWidth),
      ),
      child: isMobile 
        ? _buildMobileLayout()
        : isTablet 
          ? _buildTabletLayout()
          : _buildDesktopLayout(),
    );
  }
  
  Widget _buildMobileLayout() {
    return Column(children: [...]);
  }
  
  Widget _buildTabletLayout() {
    return Row(children: [...]);
  }
  
  Widget _buildDesktopLayout() {
    return Row(children: [...]);
  }
}
```

## 🎭 **主题定制**

### **扩展颜色系统**

```dart
// 创建自定义颜色扩展
extension MyColors on JinColors {
  static const Color brandBlue = Color(0xFF1E88E5);
  static const Color brandGreen = Color(0xFF43A047);
  
  static const LinearGradient customGradient = LinearGradient(
    colors: [brandBlue, brandGreen],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

// 使用自定义颜色
Container(
  decoration: BoxDecoration(
    gradient: MyColors.customGradient,
  ),
)
```

### **自定义组件主题**

```dart
class MyCustomTheme {
  static ThemeData get customTheme => JinTheme.lightTheme.copyWith(
    // 覆盖特定组件主题
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: MyColors.brandBlue,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(JinDimensions.radiusXl),
        ),
      ),
    ),
  );
}
```

## 🔧 **最佳实践**

### **1. 一致性原则**

```dart
// ✅ 推荐：使用设计系统定义的值
Container(
  padding: EdgeInsets.all(JinDimensions.paddingM),
  margin: EdgeInsets.only(bottom: JinDimensions.spacingL),
  decoration: BoxDecoration(
    color: JinColors.surface,
    borderRadius: BorderRadius.circular(JinDimensions.radiusL),
  ),
)

// ❌ 避免：使用硬编码的魔数
Container(
  padding: EdgeInsets.all(16),  // 硬编码
  margin: EdgeInsets.only(bottom: 24),  // 硬编码
  decoration: BoxDecoration(
    color: Color(0xFFFFFFFF),  // 硬编码颜色
    borderRadius: BorderRadius.circular(12),  // 硬编码圆角
  ),
)
```

### **2. 响应式设计**

```dart
// ✅ 推荐：响应式布局
class ResponsiveCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final cardWidth = screenWidth < JinDimensions.breakpointMobile 
      ? double.infinity 
      : JinDimensions.maxCardWidth;
      
    return JinCard(
      width: cardWidth,
      child: Text('响应式卡片'),
    );
  }
}
```

### **3. 主题适配**

```dart
// ✅ 推荐：主题自适应组件
class ThemeAdaptiveWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isDark = JinTheme.isDark(context);
    
    return Container(
      color: JinColors.getBackgroundColor(context),
      child: Text(
        '自适应文本',
        style: JinTypography.getThemeStyle(
          context, 
          JinTypography.bodyMedium,
        ),
      ),
    );
  }
}
```

### **4. 性能优化**

```dart
// ✅ 推荐：使用 const 构造函数
const JinButton(
  text: '静态按钮',
  onPressed: null,
)

// ✅ 推荐：复用样式对象
class MyStyles {
  static const titleStyle = JinTypography.headline4;
  static const cardPadding = EdgeInsets.all(JinDimensions.paddingM);
}
```

## 📚 **进阶使用**

### **自定义动画**

```dart
class AnimatedJinCard extends StatefulWidget {
  @override
  _AnimatedJinCardState createState() => _AnimatedJinCardState();
}

class _AnimatedJinCardState extends State<AnimatedJinCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: JinDimensions.durationMedium,
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 0.95,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutBack,
    ));
    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _scaleAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: JinCard(
            child: Text('动画卡片'),
          ),
        );
      },
    );
  }
}
```

## 🎯 **组件库升级**

当 JIN-UI-01 发布新版本时，按以下步骤升级：

1. **更新依赖**
```yaml
dependencies:
  jin_ui_01: ^1.1.0  # 新版本
```

2. **运行命令**
```bash
flutter pub get
flutter clean
flutter pub get
```

3. **检查破坏性变更**
查看 [CHANGELOG.md](CHANGELOG.md) 了解版本变更

4. **测试应用**
运行完整的测试套件确保兼容性

---

📖 **更多文档**：
- [组件 API 文档](API_REFERENCE.md)
- [设计规范](DESIGN_GUIDELINES.md)
- [贡献指南](CONTRIBUTING.md)

💬 **获取帮助**：
- [GitHub Issues](https://github.com/your-org/jin-ui-01/issues)
- [讨论区](https://github.com/your-org/jin-ui-01/discussions) 