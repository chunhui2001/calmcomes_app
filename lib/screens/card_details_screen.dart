import 'package:calmcomes_app/injection_container.dart';
import 'package:calmcomes_app/models/feed_item.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:palette_generator/palette_generator.dart';

part "card_details_screen.e.dart";

final log = sl<Logger>();

class CardDetailsScreen extends StatefulWidget {
  final FeedItem feedItem;

  const CardDetailsScreen({super.key, required this.feedItem});

  @override
  State<CardDetailsScreen> createState() => _CardDetailsScreenState();
}

class _CardDetailsScreenState extends State<CardDetailsScreen> {
  final TextEditingController _controller = TextEditingController();

  Color textColor = Colors.white; // 默认

  Future<void> updateTextColor(String imageUrl) async {
    final PaletteGenerator generator = await PaletteGenerator.fromImageProvider(
      NetworkImage(imageUrl),
    );

    // 取图片主要颜色
    final Color? dominant = generator.dominantColor?.color;

    if (dominant != null) {
      // 亮度计算，0~1，<0.5 为暗色背景
      final brightness = dominant.computeLuminance();
      setState(() {
        textColor = brightness > 0.5 ? Colors.black : Colors.white;
      });
    }
  }

  // 简单亮度判断，亮度高返回黑色，亮度低返回白色
  Color textColorFromBackground(Color backgroundColor) {
    log.i("textColorFromBackground: ${backgroundColor.computeLuminance()}");
    // return backgroundColor.computeLuminance() > 0.8 ? Colors.black54 : Colors.white70;
    return Colors.white70;
  }

  @override
  void initState() {
    super.initState();

    // updateTextColor(widget.feedItem.img);
  }

  @override
  Widget build(BuildContext context) {
    // ⬇ 系统键盘高度（0 表示键盘未弹出）
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    // 默认半透明遮罩颜色（可做亮度判断）
    final overlayColor = Colors.black38;

    return Scaffold(
      resizeToAvoidBottomInset: false, // 关键：我们自己手动处理键盘
      body: SafeArea(
        bottom: true,
        top: false,
        child: Stack(
          children: [
            // 背景图片
            Positioned.fill(
              child: Image.network(widget.feedItem.img, fit: BoxFit.cover),
            ),

            // 左上角返回按钮
            Positioned(top: 50, left: 16, child: _buildBackButton(context)),

            // 左下角信息（自动避开键盘）
            AnimatedPositioned(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOut,
              left: 16,
              bottom: 80 + bottomInset, // ⭐ 跟随键盘上移
              child: _buildLeftInfo(widget.feedItem),
            ),

            // 右下角操作按钮（自动避开键盘）
            AnimatedPositioned(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOut,
              right: 16,
              bottom: 80 + bottomInset, // ⭐ 跟随键盘上移
              child: _buildRightButtons(widget.feedItem),
            ),

            // 底部输入框（固定在底部）
            _buildBottomInput(),
          ],
        ),
      ),
    );
  }
}
