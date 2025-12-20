import 'rating.dart';

class Product {
  final int? id;
  final String? title;
  final double? price;
  final String? description;
  final String? category;
  final String? image;
  final Rating? rating;

  const Product({
    this.id,
    this.title,
    this.price,
    this.description,
    this.category,
    this.image,
    this.rating,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'price': price,
      'description': description,
      'category': category,
      'image': image,
      'rating': rating!.toMap(),
    };
  }

  static Product fromMap(Map<String, dynamic> data) {
    return Product(
      id: data['id'] as int,
      title: data['title'],
      price: data['price'] as double,
      description: data['description'],
      category: data['category'],
      image: data['image'],
      rating: Rating.fromMap(data['rating']),
    );
  }
}
