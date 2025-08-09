import 'package:jinkoo_demo/theme/jinkoo_theme.dart';
import 'package:flutter/material.dart';

class GlassView extends StatelessWidget {
  final AnimationController? animationController;
  final Animation<double>? animation;

  const GlassView({Key? key, this.animationController, this.animation})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animationController!,
      builder: (BuildContext context, Widget? child) {
        return FadeTransition(
          opacity: animation!,
          child: Transform(
            transform: Matrix4.translationValues(
                0.0, 30 * (1.0 - animation!.value), 0.0),
            child: Padding(
              padding: const EdgeInsets.only(
                  left: 24, right: 24, top: 0, bottom: 8),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      JinkooTheme.primaryPurple.withOpacity(0.8),
                      JinkooTheme.lightPurple.withOpacity(0.8),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(8.0),
                      bottomLeft: Radius.circular(8.0),
                      bottomRight: Radius.circular(8.0),
                      topRight: Radius.circular(68.0)),
                  boxShadow: <BoxShadow>[
                    BoxShadow(
                        color: JinkooTheme.grey.withOpacity(0.4),
                        offset: const Offset(1.1, 1.1),
                        blurRadius: 10.0),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.only(
                      top: 16, left: 16, right: 16, bottom: 16),
                  child: Column(
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: Text(
                              'Jinkoo 智能助手',
                              textAlign: TextAlign.left,
                              style: TextStyle(
                                fontFamily: JinkooTheme.fontName,
                                fontWeight: FontWeight.w600,
                                fontSize: 20,
                                letterSpacing: 0.27,
                                color: JinkooTheme.white,
                              ),
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: JinkooTheme.nearlyWhite,
                              shape: BoxShape.circle,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Image.asset(
                                'logo.png',
                                width: 20,
                                height: 20,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: Text(
                              '您的智能聊天助手已准备就绪，可以帮助您管理对话、翻译消息、生成回复建议。',
                              textAlign: TextAlign.left,
                              style: TextStyle(
                                fontFamily: JinkooTheme.fontName,
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                letterSpacing: 0.2,
                                color: JinkooTheme.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          _buildFeatureItem(Icons.translate, '智能翻译'),
                          _buildFeatureItem(Icons.auto_fix_high, '回复建议'),
                          _buildFeatureItem(Icons.summarize, '对话摘要'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildFeatureItem(IconData icon, String text) {
    return Column(
      children: <Widget>[
        Container(
          decoration: BoxDecoration(
            color: JinkooTheme.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.all(12),
          child: Icon(
            icon,
            color: JinkooTheme.white,
            size: 24,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          text,
          style: TextStyle(
            fontFamily: JinkooTheme.fontName,
            fontWeight: FontWeight.w500,
            fontSize: 12,
            color: JinkooTheme.white,
          ),
        ),
      ],
    );
  }
} 