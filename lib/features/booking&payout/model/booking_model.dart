import 'package:cloud_firestore/cloud_firestore.dart';

class BookingModel {
  final String id;
  final String userId;
  final String houseId;
  final String houseName;
  final String houseImage;
  final String locationName;
  final int monthlyPrice;
  final int months;
  final int totalPrice;
  final DateTime startDate;
  final DateTime endDate;
  final String status;
  final DateTime createdAt;

  const BookingModel({
    required this.id,
    required this.userId,
    required this.houseId,
    required this.houseName,
    required this.houseImage,
    required this.locationName,
    required this.monthlyPrice,
    required this.months,
    required this.totalPrice,
    required this.startDate,
    required this.endDate,
    required this.status,
    required this.createdAt,
  });

  bool get isActive => status == 'confirmed';
  bool get isCancelled => status == 'cancelled';

  factory BookingModel.fromDocument(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data() ?? {};
    return BookingModel(
      id: doc.id,
      userId: data['userId'] as String? ?? '',
      houseId: data['houseId'] as String? ?? '',
      houseName: data['houseName'] as String? ?? '',
      houseImage: data['houseImage'] as String? ?? '',
      locationName: data['locationName'] as String? ?? '',
      monthlyPrice: (data['monthlyPrice'] as num?)?.toInt() ?? 0,
      months: (data['months'] as num?)?.toInt() ?? 1,
      totalPrice: (data['totalPrice'] as num?)?.toInt() ?? 0,
      startDate: (data['startDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
      endDate: (data['endDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
      status: data['status'] as String? ?? 'confirmed',
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}
