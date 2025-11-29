import 'package:calmcomes_app/injection_container.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';

final log = sl<Logger>();

class Index2Screen extends StatefulWidget {
  static const routeName = "/index2";

  const Index2Screen({super.key});

  @override
  State<Index2Screen> createState() => _Index2ScreenState();
}

class _Index2ScreenState extends State<Index2Screen>
    with SingleTickerProviderStateMixin {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  late TabController _tabController;

  // 示例数据：10 个图片 + 文字
  final List<Map<String, String>> items = List.generate(1, (index) {
    return {
      'image': 'https://placehold.co/50x50', // 替换为真实图片地址
      'text': 'Item ${index + 1}',
    };
  });

  @override
  void initState() {
    super.initState();

    _tabController = TabController(length: 3, vsync: this);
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
                    isScrollable: true,                      // 可滑动，使左对齐生效
                    tabAlignment: TabAlignment.start,        // 靠左对齐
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
                      children: [Text("1"), Text("2"), Text("3")],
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

  Padding buildPadding2() {
    return Padding(
      padding: EdgeInsets.all(10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          BuildImageButton(
            imagePath:
                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQNOHZTjTNfzlxgkO93TgCsYgk4jTU9Cm0zDA&s",
            text: "每日签到",
          ),
          BuildImageButton(
            imagePath:
                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTRID1nRkaZ3Ysi0wXgi_99ZYzNZojJ2F2umQ&s",
            text: "邀请返佣",
          ),
          BuildImageButton(
            imagePath:
                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSNT92999_I2LbKoXGIM6jP22Ek-SNIgwAhBg&s",
            text: "会员中心",
          ),
          BuildImageButton(
            imagePath:
                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRWeM3wSpm-x7hk_SltDW5urc7JCK_G8HlcIQ&s",
            text: "领券中心",
          ),
          BuildImageButton(
            imagePath:
                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRxs-cOG-HxLY0l1FYIxjfo_AU5Ddidu1WSTA&s",
            text: "招聘合作",
          ),
        ],
      ),
    );
  }

  Padding buildPadding1() {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          BuildImageButton(
            imagePath:
                "https://www.pngplay.com/wp-content/uploads/13/Symbol-Logo-Transparent-Image.png",
            text: "技师",
          ),
          BuildImageButton(
            imagePath:
                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR3DuUXG2ue_bB3rkt_3mFVm_ofkL1jyq_tRw&s",
            text: "严选",
          ),
          BuildImageButton(
            imagePath:
                "https://images.vexels.com/media/users/3/142789/isolated/preview/2bfb04ad814c4995f0c537c68db5cd0b-multicolor-swirls-circle-logo.png",
            text: "理疗师",
          ),
          BuildImageButton(
            imagePath:
                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSG_to1asTtxYyJbtVoAx1UgB9ZkcKAXSx9aw&s",
            text: "特惠专区",
          ),
          BuildImageButton(
            imagePath:
                "https://cdn.pixabay.com/photo/2017/03/16/21/18/logo-2150297_640.png",
            text: "榜单",
          ),
        ],
      ),
    );
  }
}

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

class TopLeftButton extends StatelessWidget {
  const TopLeftButton({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque, // 确保空白区域也能点击
      onTap: () {
        log.i("ddd");
      },
      child: Row(
        mainAxisSize: MainAxisSize.min, // 避免占满整个左侧
        children: [
          Padding(
            padding: EdgeInsets.only(left: 10),
            child: Icon(Icons.location_on_outlined),
          ),
          ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: 200, // 最大宽度
              minWidth: 50, // 最小宽度，可选
            ),
            child: Text(
              '龙华园一1区',
              style: TextStyle(fontSize: 16, color: Colors.white),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Icon(Icons.arrow_drop_down),
        ],
      ),
    );
  }
}
