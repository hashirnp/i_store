import 'package:i_store/features/Auth/domain/entities/user.dart';

class UserModel {
  final String? id;
  final String? email;
  final String? name;

  UserModel({this.email, this.id, this.name});

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(id: json['id'], email: json['email'], name: json['name']);
  }

  User toEntity() {
    return User(id: id, email: email, name: name);
  }
}
