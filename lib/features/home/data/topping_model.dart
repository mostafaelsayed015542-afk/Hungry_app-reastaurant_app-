class ToppingModel {
  int id;
  String name;
  String image;


  ToppingModel({
    required this.id,
    required this.name,

    required this.image,

  });
  factory ToppingModel.fromjson(Map<String, dynamic> json) {
    return ToppingModel(
 id: json['id'],
      name: json['name'],
      image: json['image'],
    );
  }
}
