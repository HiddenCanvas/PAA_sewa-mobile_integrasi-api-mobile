import 'package:integrasi_api_mobile/models/user_model.dart';

class PaymentModel {
  final String? id;
  final String? paymentCode;
  final String? booking;
  final String? user;
  final UserModel? userDetail;
  final int? amount;
  final String? method;
  final String? status;
  final String? proofOfPayment;
  final String? bankName;
  final String? accountNumber;
  final String? accountName;
  final String? transactionId;
  final DateTime? paidAt;
  final DateTime? verifiedAt;

  PaymentModel({
    this.id,
    this.paymentCode,
    this.booking,
    this.user,
    this.userDetail,
    this.amount,
    this.method,
    this.status,
    this.proofOfPayment,
    this.bankName,
    this.accountNumber,
    this.accountName,
    this.transactionId,
    this.paidAt,
    this.verifiedAt,
  });

  factory PaymentModel.fromJson(Map<String, dynamic> json) {
    return PaymentModel(
      id: json['_id']?.toString() ?? json['id']?.toString(),
      paymentCode: json['paymentCode']?.toString(),
      booking: json['booking'] is String ? json['booking'] : json['booking']?['_id']?.toString(),
      user: json['user'] is String ? json['user'] : json['user']?['_id']?.toString(),
      userDetail: json['user'] is Map<String, dynamic> ? UserModel.fromJson(json['user']) : null,
      amount: json['amount'] != null ? int.tryParse(json['amount'].toString()) : null,
      method: json['method']?.toString(),
      status: json['status']?.toString(),
      proofOfPayment: json['proofOfPayment']?.toString(),
      bankName: json['bankName']?.toString(),
      accountNumber: json['accountNumber']?.toString(),
      accountName: json['accountName']?.toString(),
      transactionId: json['transactionId']?.toString(),
      paidAt: json['paidAt'] != null ? DateTime.parse(json['paidAt']) : null,
      verifiedAt: json['verifiedAt'] != null ? DateTime.parse(json['verifiedAt']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'booking': booking,
      'bookingId': booking, // Beberapa backend mengharapkan bookingId
      'amount': amount,
      'method': method,
      'proofOfPayment': proofOfPayment,
      'bankName': bankName,
      'accountNumber': accountNumber,
      'accountName': accountName,
    };
  }
}
