import 'package:flutter/material.dart';

class BuildImageButton extends StatelessWidget {
  final String imagePath; // 图片路径
  final String text; // 显示文字
  final VoidCallback? onTap; // 可选点击回调
  final double width; // 图片宽度，可选
  final double height; // 图片高度，可选

  const BuildImageButton({
    super.key,
    required this.imagePath,
    required this.text,
    this.onTap,
    this.width = 50,
    this.height = 50,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque, // 点击空白也能响应
      onTap: () {
        if (onTap != null) {
          onTap!();
        }
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          getImage(),
          const SizedBox(height: 4),
          Text(
            text,
            style: const TextStyle(fontSize: 12),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Image getImage() {
    return imagePath.startsWith("http")
        ? Image.network(
      imagePath,
      width: width,
      height: height,
      // fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) =>
          Icon(Icons.broken_image, size: width),
    )
        : Image.asset(
      imagePath,
      width: width,
      height: height,
      fit: BoxFit.cover,
    );
  }
}
