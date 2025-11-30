class FeedItem {
  final String id;
  final String name;
  final String distance;
  final String avatar;
  final String img;
  final String title;
  final String like;

  FeedItem({
    required this.id,
    required this.name,
    required this.distance,
    required this.avatar,
    required this.img,
    required this.title,
    required this.like,
  });

  /// fromJson
  factory FeedItem.fromJson(Map<String, dynamic> json) {
    return FeedItem(
      id: json["id"] as String,
      name: json["name"] as String,
      distance: json["distance"] as String,
      avatar: json["avatar"] as String,
      img: json["img"] as String,
      title: json["title"] as String,
      like: json["like"] as String,
    );
  }

  /// toJson
  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "distance": distance,
      "avatar": avatar,
      "img": img,
      "title": title,
      "like": like,
    };
  }
}