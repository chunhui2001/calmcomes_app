
import 'dart:math';

import 'package:calmcomes_app/models/feed_item.dart';
import 'package:uuid/uuid.dart';

final _rand = Random();
final _uuid = Uuid();

final List<String> names = [
  "小柒", "木木", "花花", "米粒", "阿远", "阿狸", "念念", "橘子", "可乐", "小北",
  "露西", "欣欣", "沐沐", "一一", "阿森", "小暖", "星野", "桃子", "初见", "森森",
  "蓝莓", "西西", "阿杰", "南南", "晴天", "奶酪", "七秒鱼", "小灰", "阿布", "花卷"
];

final List<String> titles = [
  "今天的天空好治愈呀",
  "秋天的氛围感穿搭",
  "咖啡馆随拍",
  "这个光真的绝了",
  "超好吃的蛋糕分享",
  "随手一拍也很好看",
  "今日份的小确幸",
  "光影真的太美了",
  "生活需要一点仪式感",
  "这张照片我太喜欢了",
  "记录生活中的美好瞬间",
  "城市角落里的温柔",
  "宝子们快来看看这个！",
  "真的绝美！",
  "温柔又浪漫的下午",
  "不经意拍到的治愈画面",
];

class FeedService {

  final List<FeedItem> items = List.generate(600, (index) {
    // 生成随机高度（400~700）
    final randomHeight = 400 + (index * 37) % 300;

    // 随机名字
    final randomName = names[_rand.nextInt(names.length)];

    // 随机头像（picsum seed 保证每个用户头像固定）
    final avatar = "https://picsum.photos/seed/avatar$index/200";

    // 随机标题
    final randomTitle = titles[index % titles.length];

    // 随机距离
    final distanceKm = (_rand.nextDouble() * 20 + 0.5); // 0.5km - 20km
    final distance = "${distanceKm.toStringAsFixed(1)}km";

    // 随机点赞
    String randomLike() {
      if (_rand.nextBool()) {
        return (_rand.nextInt(9000) + 1000).toString(); // 1000 ~ 9999
      } else {
        double w = (_rand.nextDouble() * 9) + 1; // 1.0 - 10.0
        return "${w.toStringAsFixed(1)}w";
      }
    }

    return FeedItem(
      id: _uuid.v4(),
      name: randomName,
      distance: distance,
      avatar: avatar,
      img: "https://picsum.photos/400/$randomHeight",
      title: titles[index % titles.length],
      like: randomLike(),
    );
  });

  Future<List<FeedItem>> feedsList() async {
    return items;
  }

  Future<FeedItem> getFeedById(String id) async {
    return items.firstWhere(
          (item) => item.id == id,
      orElse: () => throw Exception("FeedItem not found: $id"),
    );
  }
}