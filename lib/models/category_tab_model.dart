class CategoryTabModel {
  final String title;
  final String id;
  final String count;
  final String imgUrl;

  CategoryTabModel({
    required this.title,
    required this.count,
    required this.id,
    required this.imgUrl,
  });

  // تحويل من Map (لقراءة البيانات من Firebase أو API)
  factory CategoryTabModel.fromMap(Map<String, dynamic> map) {
    return CategoryTabModel(
      title: map['title'] ?? '',
      count: map['count'] ?? '',
      id: map['id'] ?? '',
      imgUrl: map['imgUrl'] ?? '',
    );
  }

  // تحويل إلى Map (لإرسال البيانات إلى Firebase أو API)
  Map<String, dynamic> toMap() {
    return {'title': title, 'count': count, 'imgUrl': imgUrl, 'id': id};
  }
}

List<CategoryTabModel> category = [
  CategoryTabModel(
    id: "1",
    title: "New Arrivals",
    count: "208",
    imgUrl:
        "https://images.pexels.com/photos/9594952/pexels-photo-9594952.jpeg",
  ),
  CategoryTabModel(
    id: "2",
    title: "Clothes",
    count: "358",
    imgUrl:
        "https://images.pexels.com/photos/9594682/pexels-photo-9594682.jpeg",
  ),
  CategoryTabModel(
    id: "3",
    title: "Bags",
    count: "160",
    imgUrl:
        "https://images.pexels.com/photos/22434775/pexels-photo-22434775.jpeg",
  ),
  CategoryTabModel(
    id: "4",
    title: "Shoes",
    count: "230",
    imgUrl:
        "https://images.pexels.com/photos/10954912/pexels-photo-10954912.jpeg",
  ),
  CategoryTabModel(
    id: "5",
    title: "Electronics",
    count: "248",
    imgUrl:
        "https://images.pexels.com/photos/5479765/pexels-photo-5479765.jpeg",
  ),
  CategoryTabModel(
    id: "6",
    title: "Kids",
    count: "189",
    imgUrl:
        "https://images.pexels.com/photos/8613183/pexels-photo-8613183.jpeg",
  ),
];
