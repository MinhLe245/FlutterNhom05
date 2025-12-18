// profile_api.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

// --- CÁC CLASS MODEL CON (Giữ nguyên) ---
class Address {
// ... (Giữ nguyên class Address)
  final String address;
  final String city;
  final String state;
  final String country;

  Address({required this.address, required this.city, required this.state, required this.country});

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      address: json['address'] ?? '',
      city: json['city'] ?? '',
      state: json['state'] ?? '',
      country: json['country'] ?? '',
    );
  }
}

class Company {
// ... (Giữ nguyên class Company)
  final String department;
  final String name;
  final String title;
  final Address address;

  Company({required this.department, required this.name, required this.title, required this.address});

  factory Company.fromJson(Map<String, dynamic> json) {
    return Company(
      department: json['department'] ?? '',
      name: json['name'] ?? '',
      title: json['title'] ?? '',
      address: Address.fromJson(json['address'] ?? {}),
    );
  }
}

// --- CLASS USER CHÍNH (Giữ nguyên) ---
class User {
// ... (Giữ nguyên class User)
  final int id;
  final String username;
  final String email;
  final String phone;
  final String firstName;
  final String lastName;
  final String gender;
  final String image;
  final int age;
  final String bloodGroup;
  final String university;
  final Company company;
  final Address address;

  User({
    required this.id,
    required this.username,
    required this.email,
    required this.phone,
    required this.firstName,
    required this.lastName,
    required this.gender,
    required this.image,
    required this.age,
    required this.bloodGroup,
    required this.university,
    required this.company,
    required this.address,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? 0,
      username: json['username'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      gender: json['gender'] ?? '',
      image: json['image'] ?? '',
      age: json['age'] ?? 0,
      bloodGroup: json['bloodGroup'] ?? '',
      university: json['university'] ?? '',
      company: Company.fromJson(json['company'] ?? {}),
      address: Address.fromJson(json['address'] ?? {}),
    );
  }
}

// --- CLASS PROFILE API (CẬP NHẬT LOGIC) ---
class ProfileApi {
  static const String _baseUrl = 'https://dummyjson.com/auth';

  // Hàm lấy thông tin profile đầy đủ (bằng token)
  Future<User?> _fetchFullProfile(String token) async {
    final response = await http.get(
      Uri.parse('$_baseUrl/me'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      // LƯU DỮ LIỆU PROFILE ĐẦY ĐỦ VÀO LOCAL
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('userProfile', jsonEncode(data));
      
      return User.fromJson(data);
    }
    return null;
  }

  // HÀM ĐĂNG NHẬP (Bây giờ sẽ gọi thêm _fetchFullProfile)
  Future<User?> login(String username, String password) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/login'),
      headers: <String, String>{'Content-Type': 'application/json; charset=UTF-8'},
      body: jsonEncode(<String, String>{'username': username, 'password': password}),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final token = data['accessToken'];
      
      if (token != null) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('authToken', token);
        
        // BƯỚC MỚI: Dùng token vừa lấy để gọi API lấy profile đầy đủ
        final user = await _fetchFullProfile(token);
        
        return user; // Trả về user đầy đủ
      }
    }
    return null;
  }

  // HÀM TẢI PROFILE (Chỉ lấy từ local, token hết hạn không ảnh hưởng)
  Future<User?> fetchUserProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final userJsonString = prefs.getString('userProfile');

    if (userJsonString != null) {
      final userData = jsonDecode(userJsonString);
      return User.fromJson(userData);
    }
    return null;
  }
}