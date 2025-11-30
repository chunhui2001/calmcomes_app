
part of "card_details_screen.dart";

extension _CardDetailsScreen on _CardDetailsScreenState {

  Widget _buildBackButton(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pop(context),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.black38,
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.arrow_back, color: Colors.white, size: 20),
      ),
    );
  }

  Widget _buildLeftInfo(FeedItem feedItem) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "@${feedItem.name}",
          style: TextStyle(
            color: textColor,
            fontSize: 20,
            fontWeight: FontWeight.bold,
            shadows: [
              Shadow(
                offset: Offset(1.0, 1.0), // 阴影偏移量
                blurRadius: 3.0, // 模糊半径
                color: Colors.black38, // 阴影颜色
              ),
            ],
          ),
        ),
        SizedBox(height: 4),
        Text(
          feedItem.title,
          style: TextStyle(
            color: textColor,
            fontSize: 16,
            shadows: [
              Shadow(
                offset: Offset(1.0, 1.0), // 阴影偏移量
                blurRadius: 3.0, // 模糊半径
                color: Colors.black38, // 阴影颜色
              ),
            ],
          ),
        ),
        SizedBox(height: 4),
        Text(
          feedItem.distance,
          style: TextStyle(
            color: Colors.white70,
            fontSize: 14,
            shadows: [
              Shadow(
                offset: Offset(1.0, 1.0), // 阴影偏移量
                blurRadius: 3.0, // 模糊半径
                color: Colors.black54, // 阴影颜色
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRightButtons(FeedItem feedItem) {
    return Column(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: CircleAvatar(
                radius: 25,
                backgroundImage: NetworkImage(feedItem.avatar),
              ),
            ),
            Positioned(
              bottom: -10,
              left: 0,
              right: 0,
              child: Container(
                height: 20,
                decoration: const BoxDecoration(
                  color: Colors.redAccent,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: const Icon(Icons.add, color: Colors.white, size: 18),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Stack(
          clipBehavior: Clip.none,
          children: [
            IconButton(
              icon: Icon(Icons.favorite, color: textColorFromBackground(Colors.white), size: 28),
              onPressed: () {
                // 点赞逻辑
              },
            ),
            Positioned(
              bottom: -10,
              left: 0,
              right: 0,
              child: Text(
                widget.feedItem.like, // 点赞数
                textAlign: TextAlign.center, // 横向居中
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  shadows: [
                    Shadow(
                      offset: Offset(1.0, 1.0), // 阴影偏移量
                      blurRadius: 3.0, // 模糊半径
                      color: Colors.black54, // 阴影颜色
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        IconButton(
          icon: Icon(Icons.comment, color: textColorFromBackground(Colors.white), size: 28),
          onPressed: () {},
        ),
        IconButton(
          icon: Icon(Icons.share, color: textColorFromBackground(Colors.white), size: 28),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildBottomInput() {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        color: Colors.black38, // 毛玻璃风格背景可替换
        child: Row(
          children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.black38,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: TextField(
                  controller: _controller,
                  style: const TextStyle(color: Colors.white70),
                  decoration: const InputDecoration(
                    hintText: "说点什么…",
                    hintStyle: TextStyle(color: Colors.white30),
                    border: InputBorder.none,
                    isDense: true,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            IconButton(
              icon: const Icon(
                Icons.emoji_emotions_outlined,
                color: Colors.white70,
              ),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.send, color: Colors.white70),
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}