class HomeCarouselItemModel {
  final String id; // تم تغييرها إلى String
  final String imgUrl;

  HomeCarouselItemModel({required this.id, required this.imgUrl});

  Map<String, dynamic> toMap() {
    return {'id': id, 'imgUrl': imgUrl};
  }

  factory HomeCarouselItemModel.fromMap(
    Map<String, dynamic> map, [
    String? documentId,
  ]) {
    return HomeCarouselItemModel(
      id: map['id']?.toString() ?? documentId ?? '',
      imgUrl: (map['imgUrl'] ?? map['imageUrl'] ?? '').toString().trim(),
    );
  }
}

List<HomeCarouselItemModel> homeCarouselItems = [
  HomeCarouselItemModel(
    id: '1',
    imgUrl:
        'https://images.pexels.com/photos/7987589/pexels-photo-7987589.jpeg',
  ),
  HomeCarouselItemModel(
    id: '2',
    imgUrl:
        'https://images.pexels.com/photos/5650016/pexels-photo-5650016.jpeg',
  ),
  HomeCarouselItemModel(
    id: '3',
    imgUrl:
        'https://images.pexels.com/photos/8638298/pexels-photo-8638298.jpeg',
  ),
  HomeCarouselItemModel(
    id: '4',
    imgUrl:
        'https://images.pexels.com/photos/4127632/pexels-photo-4127632.jpeg',
  ),
  HomeCarouselItemModel(
    id: '5',
    imgUrl:
        'https://images.pexels.com/photos/33008585/pexels-photo-33008585.jpeg',
  ),
];
