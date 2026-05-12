import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:integrasi_api_mobile/config/api_config.dart';
import 'package:integrasi_api_mobile/models/booking_model.dart';
import 'package:integrasi_api_mobile/services/auth_service.dart';

class BookingService {
  static Future<Map<String, String>> _authHeaders() async {
    final token = await AuthService.getToken();
    return {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
  }

  static Future<List<BookingModel>> getBookings() async {
    final url = Uri.parse('${ApiConfig.baseUrl}${ApiConfig.bookingsPrefix}');
    final headers = await _authHeaders();

    final response = await http.get(url, headers: headers);
    final body = json.decode(response.body);

    if (response.statusCode == 200) {
      final List<dynamic> bookingsJson = body['data']['bookings'] ?? [];
      return bookingsJson.map((json) => BookingModel.fromJson(json)).toList();
    } else {
      throw Exception(body['message'] ?? 'Gagal mengambil data pemesanan');
    }
  }

  static Future<BookingModel> getBookingById(String id) async {
    final url = Uri.parse('${ApiConfig.baseUrl}${ApiConfig.bookingsPrefix}/$id');
    final headers = await _authHeaders();

    final response = await http.get(url, headers: headers);
    final body = json.decode(response.body);

    if (response.statusCode == 200) {
      return BookingModel.fromJson(body['data']['booking']);
    } else {
      throw Exception(body['message'] ?? 'Pemesanan tidak ditemukan');
    }
  }

  static Future<BookingModel> createBooking(BookingModel booking) async {
    final url = Uri.parse('${ApiConfig.baseUrl}${ApiConfig.bookingsPrefix}');
    final headers = await _authHeaders();

    final response = await http.post(
      url,
      headers: headers,
      body: json.encode(booking.toJson()),
    );

    final body = json.decode(response.body);

    if (response.statusCode == 201) {
      return BookingModel.fromJson(body['data']['booking']);
    } else {
      throw Exception(body['message'] ?? 'Gagal membuat pemesanan');
    }
  }

  static Future<BookingModel> confirmBooking(String id) async {
    final url = Uri.parse('${ApiConfig.baseUrl}${ApiConfig.bookingsPrefix}/$id/confirm');
    final headers = await _authHeaders();

    final response = await http.put(
      url, 
      headers: headers,
      body: json.encode({'status': 'confirmed'}),
    );
    final body = json.decode(response.body);

    if (response.statusCode == 200) {
      return BookingModel.fromJson(body['data']['booking']);
    } else {
      throw Exception(body['message'] ?? 'Gagal mengonfirmasi pemesanan');
    }
  }

  static Future<BookingModel> cancelBooking(String id, String reason) async {
    final url = Uri.parse('${ApiConfig.baseUrl}${ApiConfig.bookingsPrefix}/$id/cancel');
    final headers = await _authHeaders();

    final response = await http.put(
      url,
      headers: headers,
      body: json.encode({'reason': reason}),
    );

    final body = json.decode(response.body);

    if (response.statusCode == 200) {
      return BookingModel.fromJson(body['data']['booking']);
    } else {
      throw Exception(body['message'] ?? 'Gagal membatalkan pemesanan');
    }
  }
}
