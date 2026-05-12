import 'package:integrasi_api_mobile/models/car_model.dart';
import 'package:integrasi_api_mobile/models/user_model.dart';

class BookingModel {
  final String? id;
  final String? bookingCode;
  final String? user;
  final String? car;
  final CarModel? carDetail;
  final UserModel? userDetail;
  final DateTime? startDate;
  final DateTime? endDate;
  final int? duration;
  final int? pricePerDay;
  final int? totalPrice;
  final String? status;
  final String? pickupLocation;
  final String? returnLocation;
  final String? notes;
  final String? paymentStatus;
  final DateTime? createdAt;

  BookingModel({
    this.id,
    this.bookingCode,
    this.user,
    this.car,
    this.carDetail,
    this.userDetail,
    this.startDate,
    this.endDate,
    this.duration,
    this.pricePerDay,
    this.totalPrice,
    this.status,
    this.pickupLocation,
    this.returnLocation,
    this.notes,
    this.paymentStatus,
    this.createdAt,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      id: json['_id']?.toString() ?? json['id']?.toString(),
      bookingCode: json['bookingCode']?.toString(),
      user: json['user'] is String ? json['user'] : json['user']?['_id']?.toString(),
      car: json['car'] is String ? json['car'] : json['car']?['_id']?.toString(),
      carDetail: json['car'] is Map<String, dynamic> ? CarModel.fromJson(json['car']) : null,
      userDetail: json['user'] is Map<String, dynamic> ? UserModel.fromJson(json['user']) : null,
      startDate: json['startDate'] != null ? DateTime.parse(json['startDate']) : null,
      endDate: json['endDate'] != null ? DateTime.parse(json['endDate']) : null,
      duration: json['duration'] != null ? int.tryParse(json['duration'].toString()) : null,
      pricePerDay: json['pricePerDay'] != null ? int.tryParse(json['pricePerDay'].toString()) : null,
      totalPrice: json['totalPrice'] != null ? int.tryParse(json['totalPrice'].toString()) : null,
      status: json['status']?.toString(),
      pickupLocation: json['pickupLocation']?.toString(),
      returnLocation: json['returnLocation']?.toString(),
      notes: json['notes']?.toString(),
      paymentStatus: json['paymentStatus']?.toString(),
      createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'car': car,
      'startDate': startDate?.toIso8601String(),
      'endDate': endDate?.toIso8601String(),
      'pickupLocation': pickupLocation,
      'returnLocation': returnLocation,
      'notes': notes,
      'pricePerDay': pricePerDay,
    };
  }
}
