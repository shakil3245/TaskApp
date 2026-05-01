import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/db/database_helper.dart';

class AuthController extends GetxController {
  var isLoggedIn = false.obs;

  @override
  void onInit() {
    checkLoginStatus();
    super.onInit();
  }

  Future<void> checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    isLoggedIn.value = prefs.getBool('is_logged_in') ?? false;
  }

  // ✅ REGISTER METHOD (ADD THIS)
  Future<void> register(String name, String email, String password) async {
    final db = await DatabaseHelper.instance.database;

    await db.insert('users', {
      'name': name,
      'email': email,
      'password': password,
    });
  }

  // LOGIN
  Future<bool> login(String email, String password) async {
    final db = await DatabaseHelper.instance.database;

    final result = await db.query(
      'users',
      where: 'email=? AND password=?',
      whereArgs: [email, password],
    );

    if (result.isNotEmpty) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('is_logged_in', true);
      isLoggedIn.value = true;
      return true;
    }

    return false;
  }

  // LOGOUT
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_logged_in', false);
    isLoggedIn.value = false;
  }
}