import 'dart:convert';
import 'package:apps/ServerUrl.dart';
import 'package:http/http.dart' as http;

import 'BookingModel.dart';

class BookingApiServices {
  final String baseUrl = ServerUrl.baseUrl;


  Future<void> sendBookingRequest({
    required String uuid,

    required String uUuid,
    required String uName,
    required String uPhone,
    required String department,

    required String rDate,
    required String field,
    required String gameType,
    required String purpose,
    required String bookedBy,
    required String startTimeSlot,
    required String endTimeSlot,
    required String status,
  }) async
  {
    final url = Uri.parse('$baseUrl/api/Booking/send_request');

    var request = http.MultipartRequest('POST', url);

    request.fields['uuid'] = uuid;
    request.fields['u_uuid'] = uUuid;
    request.fields['u_name'] = uName;
    request.fields['u_phone'] = uPhone;
    request.fields['department'] = department;
    request.fields['r_date'] = rDate;
    request.fields['field'] = field;
    request.fields['gameType'] = gameType;
    request.fields['purpose'] = purpose;
    request.fields['bookedBy'] = bookedBy;
    request.fields['start_timeSlot'] = startTimeSlot;
    request.fields['end_timeSlot'] = endTimeSlot;
    request.fields['status'] = status;

    final response = await request.send();

    if (response.statusCode == 201) {
      print('Booking request sent successfully.');
    } else if (response.statusCode == 400) {
      final body = await response.stream.bytesToString();
      final jsonBody = jsonDecode(body);
      throw Exception(jsonBody['message'] ?? 'Bad request.');
    } else if (response.statusCode == 500) {
      throw Exception("Server error while sending booking request.");
    } else {
      throw Exception("Unexpected error: ${response.statusCode}");
    }
  }


  Future<List<BookingModel>> getAllBookings() async {
    final url = Uri.parse('$baseUrl/api/Booking/getAllBookings');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = jsonDecode(response.body);
      return jsonList.map((json) => BookingModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load bookings');
    }
  }

  Future<List<BookingModel>> getBookingsByUserUUID(String uUuid) async {
    final url = Uri.parse('$baseUrl/api/Booking/getBookingsByUserUUID/$uUuid');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = jsonDecode(response.body);
      return jsonList.map((json) => BookingModel.fromJson(json)).toList();
    } else {
      throw Exception(jsonDecode(response.body)['message'] ?? 'No bookings found');
    }
  }

  Future<void> updateBooking(String uuid, UpdateBookingModel updatedBooking) async {
    final url = Uri.parse('$baseUrl/api/Booking/updateBookingByUUID/$uuid');
    final response = await http.patch(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(updatedBooking.toJson()),
    );

    if (response.statusCode != 200) {
      throw Exception(jsonDecode(response.body)['message'] ?? 'Failed to update booking');
    }
  }


  Future<void> deleteBooking(String uuid) async {
    final url = Uri.parse('$baseUrl/api/Booking/deleteBookingByUUID/$uuid');
    final response = await http.delete(url);

    if (response.statusCode != 200) {
      throw Exception(jsonDecode(response.body)['message'] ?? 'Failed to delete booking');
    }
  }
}
