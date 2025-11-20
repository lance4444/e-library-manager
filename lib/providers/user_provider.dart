import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/user.dart';

class UserProvider extends ChangeNotifier {
  User? _currentUser;

  User? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;

  // 初始化时加载保存的用户
  Future<void> loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString('current_user');
    if (userJson != null) {
      try {
        final userData = json.decode(userJson);
        _currentUser = User.fromJson(userData);
        notifyListeners();
      } catch (e) {
        print('Error loading user: $e');
      }
    }
  }

  Future<void> login(User user) async {
    _currentUser = user;

    // 保存到 SharedPreferences
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('current_user', json.encode(user.toJson()));

    notifyListeners();
  }

  Future<void> logout() async {
    _currentUser = null;

    // 清除保存的数据
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('current_user');

    notifyListeners();
  }

  Future<void> updateAvatar(String avatarUrl) async {
    if (_currentUser != null) {
      _currentUser = User(
        id: _currentUser!.id,
        username: _currentUser!.username,
        email: _currentUser!.email,
        avatar: avatarUrl,
        createdAt: _currentUser!.createdAt,
      );

      // 更新保存的数据
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
          'current_user', json.encode(_currentUser!.toJson()));

      notifyListeners();
    }
  }
}
