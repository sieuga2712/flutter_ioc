import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static const _keyToken     = 'auth_token';
  static const _keyNguoiDung = 'nguoi_dung';
  static const _keyTongQuan  = 'thong_ke_tong_quan';

  // --- Token ---

  static Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyToken, token);
  }

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyToken);
  }

  static Future<void> removeToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyToken);
  }

  // --- Người dùng ---

  static Future<void> luuNguoiDung(Map<String, String> data) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyNguoiDung, jsonEncode(data));
  }

  static Future<Map<String, String>?> layNguoiDung() async {
    final prefs = await SharedPreferences.getInstance();
    final json = prefs.getString(_keyNguoiDung);
    if (json == null) return null;
    return Map<String, String>.from(jsonDecode(json) as Map);
  }

  static Future<void> xoaNguoiDung() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyNguoiDung);
  }

  // --- Tổng quan ---

  static Future<void> luuTongQuan(List<Map<String, String>> data) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyTongQuan, jsonEncode(data));
  }

  static Future<List<Map<String, String>>?> layTongQuan() async {
    final prefs = await SharedPreferences.getInstance();
    final json = prefs.getString(_keyTongQuan);
    if (json == null) return null;
    final list = jsonDecode(json) as List;
    return list.map((e) => Map<String, String>.from(e as Map)).toList();
  }
}
