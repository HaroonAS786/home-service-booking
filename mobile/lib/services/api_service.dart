import 'dart:convert';
import 'dart:io';

class ApiService {
  ApiService({
    this.baseUrl = 'http://localhost:4200',
    this.token,
  });

  final String baseUrl;
  final String? token;

  Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String password,
    String role = 'customer',
    String? phone,
  }) {
    return _post('/auth/register', {
      'name': name,
      'email': email,
      'password': password,
      'role': role,
      if (phone != null) 'phone': phone,
    });
  }

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) {
    return _post('/auth/login', {
      'email': email,
      'password': password,
    });
  }

  Future<List<dynamic>> categories() async {
    final payload = await _get('/services/categories');
    return payload['items'] as List<dynamic>;
  }

  Future<List<dynamic>> services({String? categoryId, String? query}) async {
    final params = <String, String>{
      if (categoryId != null) 'categoryId': categoryId,
      if (query != null) 'q': query,
    };
    final uri = Uri(path: '/services', queryParameters: params.isEmpty ? null : params);
    final payload = await _get(uri.toString());
    return payload['items'] as List<dynamic>;
  }

  Future<Map<String, dynamic>> service(String id) => _get('/services/$id');

  Future<Map<String, dynamic>> provider(String id) => _get('/providers/$id');

  Future<Map<String, dynamic>> createBooking({
    required String serviceId,
    required String scheduledAt,
    required String address,
    String? notes,
  }) {
    return _post('/bookings', {
      'serviceId': serviceId,
      'scheduledAt': scheduledAt,
      'address': address,
      if (notes != null) 'notes': notes,
    });
  }

  Future<List<dynamic>> myBookings() async {
    final payload = await _get('/bookings/my');
    return payload['items'] as List<dynamic>;
  }

  Future<Map<String, dynamic>> requestQuote({
    required String categoryId,
    required String description,
    required String address,
    String? serviceId,
    String? providerId,
  }) {
    return _post('/quotes', {
      'categoryId': categoryId,
      'description': description,
      'address': address,
      if (serviceId != null) 'serviceId': serviceId,
      if (providerId != null) 'providerId': providerId,
    });
  }

  Future<Map<String, dynamic>> createPaymentIntent({
    required double amount,
    required String currency,
    String? bookingId,
  }) {
    return _post('/payments/create-intent', {
      'amount': amount,
      'currency': currency,
      if (bookingId != null) 'bookingId': bookingId,
    });
  }

  Future<Map<String, dynamic>> _get(String path) async {
    final client = HttpClient();
    final request = await client.getUrl(Uri.parse('$baseUrl$path'));
    _applyHeaders(request);
    final response = await request.close();
    return _decode(response);
  }

  Future<Map<String, dynamic>> _post(
    String path,
    Map<String, dynamic> body,
  ) async {
    final client = HttpClient();
    final request = await client.postUrl(Uri.parse('$baseUrl$path'));
    _applyHeaders(request);
    request.write(jsonEncode(body));
    final response = await request.close();
    return _decode(response);
  }

  void _applyHeaders(HttpClientRequest request) {
    request.headers.contentType = ContentType.json;
    if (token != null) {
      request.headers.set(HttpHeaders.authorizationHeader, 'Bearer $token');
    }
  }

  Future<Map<String, dynamic>> _decode(HttpClientResponse response) async {
    final text = await utf8.decoder.bind(response).join();
    final decoded = jsonDecode(text);
    if (decoded is List<dynamic>) {
      return {'items': decoded};
    }
    return decoded as Map<String, dynamic>;
  }
}
