class PostBikeModel {
  final String? brand;
  final String? model;

  PostBikeModel({this.brand, this.model});

  PostBikeModel copyWith({String? brand, String? model}) =>
      PostBikeModel(brand: brand ?? this.brand, model: model ?? this.model);

  factory PostBikeModel.fromJson(Map<String, dynamic> json) =>
      PostBikeModel(brand: json['brand'], model: json['model']);

  Map<String, dynamic> toJson() => {'brand': brand, 'model': model};
}
