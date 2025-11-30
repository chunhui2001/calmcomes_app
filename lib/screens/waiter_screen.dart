import 'package:calmcomes_app/injection_container.dart';
import 'package:calmcomes_app/navigate/navigate.dart';
import 'package:calmcomes_app/screens/index_screen.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';

final log = sl<Logger>();

class WaitersScreen extends StatefulWidget {
  static const routeName = "/waiters-screen";

  const WaitersScreen({super.key});

  @override
  State<WaitersScreen> createState() => _WaitersScreen();
}

class _WaitersScreen extends State<WaitersScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        automaticallyImplyLeading: false, // 不显示后退按钮
        centerTitle: false,
        titleSpacing: 0, // 去掉默认左右间距
        title: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min, // 避免占满整个左侧
              crossAxisAlignment: CrossAxisAlignment.center, // 确保垂直居中
              children: [
                GestureDetector(
                  behavior: HitTestBehavior.opaque, // 确保空白区域也能点击
                  onTap: () {
                    Navigate.pushReplacement(
                      context,
                      IndexScreen.routeName,
                      IndexScreen(),
                    );
                  },
                  child: Padding(
                    padding: EdgeInsets.only(left: 16),
                    child: Icon(Icons.arrow_back_ios),
                  ),
                ),

                Container(
                  constraints: const BoxConstraints(
                    maxWidth: 200,
                    minWidth: 50,
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 2), // 内边距可选
                  decoration: BoxDecoration(
                    // color: Colors.white24, // 背景色
                    borderRadius: BorderRadius.circular(4), // 圆角可选
                  ),
                  child: const Text(
                    '龙华园一1区',
                    style: TextStyle(fontSize: 18, color: Colors.white),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Icon(Icons.arrow_drop_down),
                // const SizedBox(width: 8),
              ],
            ),

            const SizedBox(width: 8),
            // 搜索框，占据中间剩余空间
            Expanded(
              child: Container(
                height: 36,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: const [
                    Icon(Icons.search_sharp, color: Colors.white70, size: 22),
                    SizedBox(width: 4),
                    Expanded(
                      child: TextField(
                        style: TextStyle(color: Colors.white, fontSize: 14),
                        decoration: InputDecoration(
                          hintText: "搜索",
                          hintStyle: TextStyle(
                            color: Colors.white54,
                            fontSize: 14,
                          ),
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(width: 8),
            Image.network(
              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQNOHZTjTNfzlxgkO93TgCsYgk4jTU9Cm0zDA&s",
              width: 35,
              height: 35,
              // fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) =>
                  Icon(Icons.broken_image, size: 50),
            ),

            SizedBox(width: 12),
          ],
        ),
      ),
      body: Text("Waiter Screen"),
    );
  }
}
