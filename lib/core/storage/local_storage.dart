import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static const _keyToken        = 'auth_token';
  static const _keyExpiresAt   = 'expires_at';
  static const _keyNguoiDung   = 'nguoi_dung';
  static const _keyTaiKhoanChon = 'tai_khoan_chon';
  static const _keyListQuyen    = 'list_quyen';
  static const _keyListMenu     = 'list_menu';
  static const _keyGhiNho      = 'ghi_nho_dang_nhap';
  static const _keyTenDaNhap   = 'ten_tai_khoan_da_luu';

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

  static Future<void> saveExpiresAt(int millisecondsSinceEpoch) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyExpiresAt, millisecondsSinceEpoch.toString());
  }

  static Future<void> removeExpiresAt() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyExpiresAt);
  }

  static Future<bool> isTokenValid() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString(_keyToken);
    if (token == null) return false;
    final raw = prefs.getString(_keyExpiresAt);
    if (raw == null) return false;
    final expiresAt = int.tryParse(raw);
    if (expiresAt == null) return false;
    return DateTime.now().millisecondsSinceEpoch < expiresAt;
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

  // --- Tài khoản chọn ---

  static Future<void> luuTaiKhoanChon(Map<String, String> data) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyTaiKhoanChon, jsonEncode(data));
  }

  static Future<Map<String, String>?> layTaiKhoanChon() async {
    final prefs = await SharedPreferences.getInstance();
    final json = prefs.getString(_keyTaiKhoanChon);
    if (json == null) return null;
    return Map<String, String>.from(jsonDecode(json) as Map);
  }

  static Future<void> xoaTaiKhoanChon() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyTaiKhoanChon);
  }

  // --- Quyền ---

  static Future<void> luuListQuyen(List<String> data) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_keyListQuyen, data);
  }

  static Future<List<String>?> layListQuyen() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_keyListQuyen);
  }

  static Future<void> xoaListQuyen() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyListQuyen);
  }

  // --- Ghi nhớ đăng nhập ---

  static Future<void> saveGhiNho(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyGhiNho, value);
  }

  static Future<bool> layGhiNho() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyGhiNho) ?? false;
  }

  static Future<void> saveTenDaNhap(String username) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyTenDaNhap, username);
  }

  static Future<String?> layTenDaNhap() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyTenDaNhap);
  }

  static Future<void> xoaTenDaNhap() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyTenDaNhap);
  }

  // --- Menu ---

  static Future<void> luuListMenu(List<Map<String, dynamic>> data) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyListMenu, jsonEncode(data));
  }

  static Future<List<Map<String, dynamic>>?> layListMenu() async {
    final prefs = await SharedPreferences.getInstance();
    final json = prefs.getString(_keyListMenu);
    if (json == null) return null;
    final list = jsonDecode(json) as List;
    return list.map((e) => Map<String, dynamic>.from(e as Map)).toList();
  }

  static Future<void> xoaListMenu() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyListMenu);
  }
}
