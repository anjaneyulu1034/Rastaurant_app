import 'dart:convert';

import 'package:http/http.dart' as http;

const String apiBase = 'https://api.foodeez.in/v1';
const String wsBase = 'wss://ws.foodeez.in';

String? _authToken;

void setAuthToken(String? token) => _authToken = token;

Future<dynamic> apiRequest(
  String path, {
  String method = 'GET',
  Map<String, dynamic>? body,
}) async {
  final uri = Uri.parse('$apiBase$path');
  final headers = <String, String>{
    'Content-Type': 'application/json',
    if (_authToken != null) 'Authorization': 'Bearer $_authToken',
  };

  late final http.Response res;
  switch (method.toUpperCase()) {
    case 'POST':
      res = await http.post(uri, headers: headers, body: body != null ? jsonEncode(body) : null);
    case 'PATCH':
      res = await http.patch(uri, headers: headers, body: body != null ? jsonEncode(body) : null);
    case 'DELETE':
      res = await http.delete(uri, headers: headers);
    default:
      res = await http.get(uri, headers: headers);
  }

  if (res.statusCode < 200 || res.statusCode >= 300) {
    throw Exception('API ${res.statusCode}: ${res.body}');
  }
  if (res.body.isEmpty) return null;
  return jsonDecode(res.body);
}

class AuthApi {
  static Future<dynamic> sendOtp(String phone) =>
      apiRequest('/auth/otp/send', method: 'POST', body: {'phone': phone});

  static Future<dynamic> verifyOtp(String phone, String otp) =>
      apiRequest('/auth/otp/verify', method: 'POST', body: {'phone': phone, 'otp': otp});

  static Future<dynamic> logout() => apiRequest('/auth/logout', method: 'POST');
}

enum OrderStatus {
  placed,
  accepted,
  preparing,
  ready,
  riderAssigned,
  pickedUp,
  outForDelivery,
  delivered,
  cancelled,
  rejected,
}

class PartnerApi {
  static Future<dynamic> register(Map<String, dynamic> payload) =>
      apiRequest('/partners/restaurants/register', method: 'POST', body: payload);

  static Future<dynamic> me() => apiRequest('/restaurants/me');

  static Future<dynamic> update(Map<String, dynamic> patch) =>
      apiRequest('/restaurants/me', method: 'PATCH', body: patch);

  static Future<dynamic> setOpen(bool isOpen) =>
      apiRequest('/restaurants/me', method: 'PATCH', body: {'isOpen': isOpen});

  static Future<dynamic> setRadius(double deliveryRadiusKm) => apiRequest(
        '/restaurants/me',
        method: 'PATCH',
        body: {'deliveryRadiusKm': deliveryRadiusKm},
      );
}

class MenuApi {
  static Future<dynamic> list() => apiRequest('/restaurants/me/menu');

  static Future<dynamic> addItem(Map<String, dynamic> item) =>
      apiRequest('/restaurants/me/menu', method: 'POST', body: item);

  static Future<dynamic> updateItem(String id, Map<String, dynamic> patch) =>
      apiRequest('/restaurants/me/menu/$id', method: 'PATCH', body: patch);

  static Future<dynamic> deleteItem(String id) =>
      apiRequest('/restaurants/me/menu/$id', method: 'DELETE');
}

class RestOrderApi {
  static Future<dynamic> active() => apiRequest('/restaurants/me/orders?status=active');

  static Future<dynamic> history() => apiRequest('/restaurants/me/orders');

  static Future<dynamic> accept(String id) =>
      apiRequest('/orders/$id/accept', method: 'POST');

  static Future<dynamic> reject(String id, String reason) =>
      apiRequest('/orders/$id/reject', method: 'POST', body: {'reason': reason});

  static Future<dynamic> ready(String id) =>
      apiRequest('/orders/$id/ready', method: 'POST');
}

class SettlementApi {
  static Future<dynamic> daily() => apiRequest('/restaurants/me/settlements');

  static Future<dynamic> subscription() => apiRequest('/restaurants/me/subscription');
}
