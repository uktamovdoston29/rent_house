import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive/hive.dart';

part 'house_model.g.dart';

@HiveType(typeId: 0)
class HouseModel {
  @HiveField(1)
  final String id;

  @HiveField(2)
  final String image; // birinchi rasm (eski maydon, moslik uchun)

  @HiveField(3)
  final double? latitude;

  @HiveField(4)
  final double? longitude;

  @HiveField(5)
  final String locationName; // manzil

  @HiveField(6)
  final String name;

  @HiveField(7)
  final int price;

  @HiveField(8)
  final double rating;

  @HiveField(9, defaultValue: 0)
  final int rooms;

  @HiveField(10, defaultValue: '')
  final String ownerPhone;

  @HiveField(11, defaultValue: <String>[])
  final List<String> audience; // boys, girls, students, family, foreigners

  @HiveField(12, defaultValue: <String>[])
  final List<String> amenities;

  @HiveField(13, defaultValue: <String>[])
  final List<String> images;

  const HouseModel({
    required this.id,
    required this.image,
    this.latitude,
    this.longitude,
    required this.locationName,
    required this.name,
    required this.price,
    required this.rating,
    this.rooms = 0,
    this.ownerPhone = '',
    this.audience = const [],
    this.amenities = const [],
    this.images = const [],
  });

  bool get hasLocation => latitude != null && longitude != null;

  /// Barcha rasmlar (images bo'sh bo'lsa, eski `image` dan foydalanadi)
  List<String> get allImages =>
      images.isNotEmpty ? images : (image.isNotEmpty ? [image] : const []);

  factory HouseModel.fromDocument(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? <String, dynamic>{};
    final geo = data['location'];
    final GeoPoint? point = geo is GeoPoint ? geo : null;

    final images = _stringList(data['images']);
    final singleImage = (data['image'] as String?) ?? '';

    return HouseModel(
      id: doc.id,
      image: singleImage.isNotEmpty
          ? singleImage
          : (images.isNotEmpty ? images.first : ''),
      latitude: point?.latitude,
      longitude: point?.longitude,
      locationName: (data['location_name'] ?? '').toString(),
      name: (data['name'] ?? '').toString(),
      price: (data['price'] as num?)?.toInt() ?? 0,
      rating: (data['rating'] as num?)?.toDouble() ?? 0.0,
      rooms: (data['rooms'] as num?)?.toInt() ?? 0,
      ownerPhone: (data['owner_phone'] ?? '').toString(),
      audience: _stringList(data['audience']),
      amenities: _stringList(data['amenities']),
      images: images,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'image': image,
      if (hasLocation) 'location': GeoPoint(latitude!, longitude!),
      'location_name': locationName,
      'name': name,
      'price': price,
      'rating': rating,
      'rooms': rooms,
      'owner_phone': ownerPhone,
      'audience': audience,
      'amenities': amenities,
      'images': images,
    };
  }

  static List<String> _stringList(dynamic value) {
    if (value is List) {
      return value.map((e) => e.toString()).toList();
    }
    return const [];
  }
}