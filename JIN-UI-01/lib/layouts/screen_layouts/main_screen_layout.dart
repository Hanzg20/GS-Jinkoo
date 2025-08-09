import 'package:flutter/material.dart';
import '../../theme/jin_theme.dart';
import '../../theme/colors.dart';
import '../../theme/dimensions.dart';

/// JIN-UI-01 主屏幕布局组件
/// 
/// 提供标准的企业级应用主屏幕布局结构
class MainScreenLayout extends StatelessWidget {
  const MainScreenLayout({
    Key? key,
    required this.body,
    this.appBar,
    this.bottomNavigationBar,
    this.floatingActionButton,
    this.drawer,
    this.backgroundColor,
    this.padding,
  }) : super(key: key);

  final Widget body;
  final PreferredSizeWidget? appBar;
  final Widget? bottomNavigationBar;
  final Widget? floatingActionButton;
  final Widget? drawer;
  final Color? backgroundColor;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor ?? JinColors.getBackgroundColor(context),
      appBar: appBar,
      drawer: drawer,
      body: Container(
        padding: padding ?? const EdgeInsets.all(JinDimensions.paddingM),
        child: body,
      ),
      bottomNavigationBar: bottomNavigationBar,
      floatingActionButton: floatingActionButton,
    );
  }
} 