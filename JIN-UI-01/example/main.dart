import 'package:flutter/material.dart';
import '../lib/jin_ui_01.dart';

void main() {
  runApp(const JinUI01ExampleApp());
}

class JinUI01ExampleApp extends StatelessWidget {
  const JinUI01ExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'JIN-UI-01 Template Demo',
      debugShowCheckedModeBanner: false,
      theme: JinTheme.lightTheme,
      darkTheme: JinTheme.darkTheme,
      home: const ExampleHomePage(),
    );
  }
}

class ExampleHomePage extends StatelessWidget {
  const ExampleHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('JIN-UI-01 组件演示'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(JinDimensions.paddingM),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 标题区域
            Text(
              'JIN-UI-01 企业级 UI 模板库',
              style: JinTypography.headline2,
            ),
            const SizedBox(height: JinDimensions.spacingS),
            Text(
              '现代化、企业级、可复用的 Flutter UI 组件生态系统',
              style: JinTypography.bodyMedium,
            ),
            const SizedBox(height: JinDimensions.spacingXl),

            // 按钮示例
            _buildSection(
              title: '按钮组件',
              child: Column(
                children: [
                  JinButton(
                    text: '主要按钮',
                    onPressed: () {},
                    type: JinButtonType.primary,
                  ),
                  const SizedBox(height: JinDimensions.spacingM),
                  JinButton(
                    text: '次要按钮',
                    onPressed: () {},
                    type: JinButtonType.secondary,
                  ),
                  const SizedBox(height: JinDimensions.spacingM),
                  JinButton(
                    text: '带图标按钮',
                    icon: Icons.star,
                    onPressed: () {},
                  ),
                ],
              ),
            ),

            // 卡片示例
            _buildSection(
              title: '卡片组件',
              child: Column(
                children: [
                  JinCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('基础卡片', style: JinTypography.headline5),
                        const SizedBox(height: JinDimensions.spacingS),
                        Text('这是一个基础的企业级卡片组件示例', style: JinTypography.bodyMedium),
                      ],
                    ),
                  ),
                  const SizedBox(height: JinDimensions.spacingM),
                  JinGradientCard(
                    gradient: JinColors.primaryGradient,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('渐变卡片', style: JinTypography.withColor(JinTypography.headline5, JinColors.white)),
                        const SizedBox(height: JinDimensions.spacingS),
                        Text('带有渐变背景的卡片组件', style: JinTypography.withColor(JinTypography.bodyMedium, JinColors.white)),
                      ],
                    ),
                  ),
                  const SizedBox(height: JinDimensions.spacingM),
                  JinInfoCard(
                    type: JinCardType.success,
                    child: Row(
                      children: [
                        Icon(Icons.check_circle, color: JinColors.success),
                        const SizedBox(width: JinDimensions.spacingS),
                        Expanded(
                          child: Text('成功状态卡片', style: JinTypography.bodyMedium),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // 颜色示例
            _buildSection(
              title: '颜色系统',
              child: Wrap(
                spacing: JinDimensions.spacingS,
                runSpacing: JinDimensions.spacingS,
                children: [
                  _buildColorCard('主色调', JinColors.primary),
                  _buildColorCard('辅助色', JinColors.secondary),
                  _buildColorCard('强调色', JinColors.accent),
                  _buildColorCard('成功色', JinColors.success),
                  _buildColorCard('警告色', JinColors.warning),
                  _buildColorCard('错误色', JinColors.error),
                ],
              ),
            ),

            // 字体示例
            _buildSection(
              title: '字体系统',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('超大标题 (H1)', style: JinTypography.headline1),
                  Text('大标题 (H2)', style: JinTypography.headline2),
                  Text('中标题 (H3)', style: JinTypography.headline3),
                  Text('小标题 (H4)', style: JinTypography.headline4),
                  const SizedBox(height: JinDimensions.spacingS),
                  Text('大正文', style: JinTypography.bodyLarge),
                  Text('中正文', style: JinTypography.bodyMedium),
                  Text('小正文', style: JinTypography.bodySmall),
                  const SizedBox(height: JinDimensions.spacingS),
                  Text('按钮文本', style: JinTypography.button),
                  Text('标签文本', style: JinTypography.labelLarge),
                  Text('提示文本', style: JinTypography.caption),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({required String title, required Widget child}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: JinTypography.headline4),
        const SizedBox(height: JinDimensions.spacingM),
        child,
        const SizedBox(height: JinDimensions.spacingXl),
      ],
    );
  }

  Widget _buildColorCard(String name, Color color) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(JinDimensions.radiusM),
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
        ),
        const SizedBox(height: JinDimensions.spacingXs),
        Text(name, style: JinTypography.caption),
      ],
    );
  }
} 