import 'package:calmcomes_app/injection_container.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';


final log = sl<Logger>();

class IndexScreenSliver extends StatefulWidget {
  static const routeName = "/index-sliver";

  const IndexScreenSliver({super.key});

  @override
  State<IndexScreenSliver> createState() => _IndexScreenSliverState();
}

class _IndexScreenSliverState extends State<IndexScreenSliver>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        body: CustomScrollView(
          slivers: [
            // 顶部 AppBar + 顶部按钮行
            SliverAppBar(
              pinned: true,
              backgroundColor: Colors.pinkAccent,
              automaticallyImplyLeading: false,
              leadingWidth: 260,
              leading: const TopLeftButton(),
              expandedHeight: 160,
              flexibleSpace: FlexibleSpaceBar(
                background: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    buildPadding1(),
                    buildPadding2(),
                  ],
                ),
              ),
            ),

            // 粘性 TabBar
            SliverPersistentHeader(
              pinned: true,
              delegate: _SliverAppBarDelegate(
                TabBar(
                  controller: _tabController,
                  isScrollable: true,
                  tabAlignment: TabAlignment.start,
                  // indicator: const SizedBox.shrink(),
                  tabs: const [
                    Tab(text: "附近"),
                    Tab(text: "关注"),
                    Tab(text: "推荐"),
                  ],
                ),
              ),
            ),

            // TabBarView 内容
            SliverFillRemaining(
              child: TabBarView(
                controller: _tabController,
                children: const [
                  Center(child: Text("renent")),
                  Center(child: Text("2")),
                  Center(child: Text("3")),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 顶部第一排按钮
  Padding buildPadding1() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: const [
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

  // 顶部第二排按钮
  Padding buildPadding2() {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: const [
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
}

// 自定义 SliverPersistentHeader delegate
class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar _tabBar;

  _SliverAppBarDelegate(this._tabBar);

  @override
  double get minExtent => _tabBar.preferredSize.height;

  @override
  double get maxExtent => _tabBar.preferredSize.height;

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: Colors.white, // TabBar 背景色
      child: _tabBar,
    );
  }

  @override
  bool shouldRebuild(_SliverAppBarDelegate oldDelegate) {
    return false;
  }
}

// 顶部左侧按钮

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

// 按钮控件
class BuildImageButton extends StatelessWidget {
  final String imagePath;
  final String text;
  final VoidCallback? onTap;
  final double width;
  final double height;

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
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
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
