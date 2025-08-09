import 'package:flutter/material.dart';
import 'package:jinkoo_demo/theme/jinkoo_theme.dart';

class TrainingScreen extends StatefulWidget {
  const TrainingScreen({Key? key, this.animationController}) : super(key: key);

  final AnimationController? animationController;

  @override
  _TrainingScreenState createState() => _TrainingScreenState();
}

class _TrainingScreenState extends State<TrainingScreen>
    with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: JinkooTheme.background,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Column(
          children: <Widget>[
            SizedBox(
              height: MediaQuery.of(context).padding.top,
            ),
            Padding(
              padding: const EdgeInsets.only(
                  left: 16, right: 16, top: 16 - 8.0),
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 8, right: 8),
                      child: Text(
                        '功能页面',
                        textAlign: TextAlign.left,
                        style: TextStyle(
                          fontFamily: JinkooTheme.fontName,
                          fontWeight: FontWeight.w700,
                          fontSize: 22 + 6 - 6 * 1,
                          letterSpacing: 1.2,
                          color: JinkooTheme.darkerText,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Icon(
                      Icons.construction,
                      size: 80,
                      color: JinkooTheme.primaryPurple.withOpacity(0.6),
                    ),
                    SizedBox(height: 16),
                    Text(
                      '功能开发中',
                      style: TextStyle(
                        fontFamily: JinkooTheme.fontName,
                        fontWeight: FontWeight.w600,
                        fontSize: 20,
                        color: JinkooTheme.darkerText,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      '敬请期待更多功能',
                      style: TextStyle(
                        fontFamily: JinkooTheme.fontName,
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        color: JinkooTheme.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
} 