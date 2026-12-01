import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:rent_house/features/booking&payout/model/booking_model.dart';
import 'package:rent_house/features/home/model/house_model.dart';

class BookingService {
  BookingService._();

  static final _collection = FirebaseFirestore.instance.collection('bookings');

  static String? get _uid => FirebaseAuth.instance.currentUser?.uid;

  static Stream<List<BookingModel>> watchMyBookings() {
    final uid = _uid;
    if (uid == null) {
      return Stream.value(const []);
    }

    return _collection.where('userId', isEqualTo: uid).snapshots().map((snap) {
      final items = snap.docs
          .map((doc) => BookingModel.fromDocument(doc))
          .toList();
      items.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return items;
    });
  }

  static Future<void> createBooking({
    required HouseModel house,
    required DateTime startDate,
    required int months,
  }) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      throw Exception('login-required');
    }
    if (months < 1) {
      throw Exception('invalid-months');
    }

    final endDate = DateTime(
      startDate.year,
      startDate.month + months,
      startDate.day,
    );
    final totalPrice = house.price * months;

    await _collection.add({
      'userId': user.uid,
      'userEmail': user.email,
      'houseId': house.id,
      'houseName': house.name,
      'houseImage': house.image,
      'locationName': house.locationName,
      'monthlyPrice': house.price,
      'months': months,
      'totalPrice': totalPrice,
      'startDate': Timestamp.fromDate(startDate),
      'endDate': Timestamp.fromDate(endDate),
      'status': 'confirmed',
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  static Future<void> cancelBooking(String bookingId) async {
    await _collection.doc(bookingId).update({
      'status': 'cancelled',
      'cancelledAt': FieldValue.serverTimestamp(),
    });
  }
}
