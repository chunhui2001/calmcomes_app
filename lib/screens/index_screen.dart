
import 'package:calmcomes_app/injection_container.dart';
import 'package:calmcomes_app/models/feed_item.dart';
import 'package:calmcomes_app/navigate/navigate.dart';
import 'package:calmcomes_app/screens/card_details_screen.dart';
import 'package:calmcomes_app/screens/waiter_screen.dart';
import 'package:calmcomes_app/services/feeds_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:logger/logger.dart';
import 'package:calmcomes_app/component/image_button.dart';

part "index_screen.e.dart";

final log = sl<Logger>();

class IndexScreen extends StatefulWidget {
  static const routeName = "/index-screen";

  const IndexScreen({super.key});

  @override
  State<IndexScreen> createState() => _IndexScreen();
}

class _IndexScreen extends State<IndexScreen>
    with SingleTickerProviderStateMixin {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  late TabController _tabController;

  final feedService = sl<FeedService>();

  List<FeedItem>? items;

  @override
  void initState() {
    super.initState();

    _tabController = TabController(length: 3, vsync: this);

    feedService.feedsList().then((list) => {

      setState(() {
        items = list;
      })
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        // title: Text("设备信息"),
        automaticallyImplyLeading: false, // 不显示后退按钮
        leadingWidth: 260, // 增加左边区域宽度
        leading: TopLeftButton(),
      ),
      body: Column(
        children: [
          buildPadding1(),
          buildPadding2(),
          Expanded(
            child: DefaultTabController(
              length: 3,
              child: Column(
                children: [
                  TabBar(
                    controller: _tabController,
                    isScrollable: true, // 可滑动，使左对齐生效
                    tabAlignment: TabAlignment.start, // 靠左对齐
                    // indicator: SizedBox.shrink(),      // 去掉底部指示器
                    tabs: [
                      Tab(text: "附近"),
                      Tab(text: "关注"),
                      Tab(text: "推荐"),
                      // Tab(text: "热门话题"),
                    ],
                  ),
                  SizedBox(),
                  Expanded(
                    child: TabBarView(
                      controller: _tabController,
                      children: [
                        MasonryGridView.count(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 16,
                          ),
                          crossAxisCount: 2, // 两列
                          mainAxisSpacing: 12, // 上下间距
                          crossAxisSpacing: 12, // 左右间距
                          physics: const BouncingScrollPhysics(), // iOS 回弹
                          itemCount: items == null ? 0 : items!.length,
                          itemBuilder: (context, index) {
                            final data = items![index];
                            return Card1(
                              imageUrl: data.img,
                              title: data.title,
                              like: data.like,
                              name: data.name,
                              distance: data.distance,
                              avatar: data.avatar,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => CardDetailsScreen(
                                      feedItem: data,
                                    ),
                                  ),
                                );
                              }
                            );
                          },
                        ),
                        Text("2"),
                        Text("3"),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class Card1 extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String like;
  final String name;
  final String distance;
  final String avatar;

  final VoidCallback? onTap; // <-- 添加这一行

  const Card1({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.like,
    required this.name,
    required this.distance,
    required this.avatar,
    this.onTap, // <-- 接收 onTap
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 图片 + 点赞
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(imageUrl, fit: BoxFit.cover),
              ),

              // 右下角点赞数
              Positioned(
                bottom: 8,
                right: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                  decoration: BoxDecoration(
                    color: Colors.black45,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.favorite, size: 14, color: Colors.redAccent),
                      const SizedBox(width: 4),
                      Text(
                        like,
                        style: const TextStyle(fontSize: 12, color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          // 文本标题（两行）
          Text(
            title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          ),

          const SizedBox(height: 8),
          // 头像 + 名字 + 距离
          Row(
            children: [
              // 头像
              ClipOval(
                child: Image.network(
                  avatar,
                  width: 26,
                  height: 26,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 8),

              // 名字
              Expanded(
                child: Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                ),
              ),

              // 距离
              Text(
                distance,
                style: const TextStyle(fontSize: 12, color: Colors.black45),
              ),
            ],
          ),

          const SizedBox(height: 6),

        ],
      ),
    );
  }
}

class TopLeftButton extends StatelessWidget {
  const TopLeftButton({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque, // 确保空白区域也能点击
      onTap: () {},
      child: Row(
        mainAxisSize: MainAxisSize.min, // 避免占满整个左侧
        children: [
          Padding(
            padding: EdgeInsets.only(left: 16),
            child: Icon(Icons.location_on_outlined),
          ),
          ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: 200, // 最大宽度
              minWidth: 50, // 最小宽度，可选
            ),
            child: Padding(
              padding: EdgeInsets.only(left: 2),
              child: Text(
                '龙华园一1区',
                style: TextStyle(fontSize: 16, color: Colors.white),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          Icon(Icons.arrow_drop_down),
        ],
      ),
    );
  }
}
