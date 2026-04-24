
class UserModel {
  final String name;
  final String email;
  final String? image;
  final String? token;
  final String? address;
  final String? visa;

  UserModel({
    required this.name,
    required this.email,
    this.image,
    this.token,
    this.address,
    this.visa,
  });
  factory UserModel.fromjson(Map<String, dynamic> json) {
    return UserModel(
      name: json['name'].toString(),
      email: json['email'].toString(),
      image: json['image'].toString(),
      token: json['token'],
      address: json['address'].toString(),
      visa: json['Visa'].toString(),
    );
  }
}
// class UserModel {
//   final String name;
//   final String email;
//   final String? image;
//   final String? token;
//   final String? vesa;
//   final String? address;

//   UserModel({
//     required this.name,
//     required this.email,
//     this.image,
//     this.token,
//     this.address,
//     this.vesa,
//   });

//   factory UserModel.fromjson(Map<String, dynamic> json) {
//     return UserModel(
//       name: json['name']?.toString() ?? '',
//       email: json['email']?.toString() ?? '',
//       image: json['image']?.toString(),
//       token: json['token'],
//       address: json['address']?.toString(),

//       // المهم
//       vesa: json['Visa']?.toString(),
//     );
//   }
// }



