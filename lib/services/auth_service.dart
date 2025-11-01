import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';

// Service quản lý authentication và user role
class AuthService {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  User? _currentUser;

  User? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;
  bool get isAdmin => _currentUser?.isAdmin ?? false;

  // Khởi tạo - load user từ SharedPreferences
  Future<void> initialize() async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString('user_id');
    final userRole = prefs.getString('user_role');

    if (userId != null) {
      // Mock user data
      _currentUser = User(
        id: userId,
        name: userRole == 'admin' ? 'Admin User' : 'Nguyễn Văn A',
        email: userRole == 'admin' ? 'admin@fooddelivery.com' : 'nguyenvana@email.com',
        role: userRole == 'admin' ? UserRole.admin : UserRole.customer,
        phone: '0123456789',
        address: '123 Nguyễn Văn Linh, Quận 7, TP.HCM',
      );
    }
  }

  // Đăng nhập
  Future<bool> login(String email, String password) async {
    // Mock login logic
    // Trong thực tế sẽ gọi API

    UserRole role;
    String name;

    // Demo: admin@admin.com / password = admin → Admin
    // Các email khác → Customer
    if (email.toLowerCase() == 'admin@admin.com' && password == 'admin123') {
      role = UserRole.admin;
      name = 'Admin User';
    } else {
      role = UserRole.customer;
      name = 'Nguyễn Văn A';
    }

    _currentUser = User(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      email: email,
      role: role,
      phone: '0123456789',
      address: '123 Nguyễn Văn Linh, Quận 7, TP.HCM',
    );

    // Lưu vào SharedPreferences
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_id', _currentUser!.id);
    await prefs.setString('user_role', role == UserRole.admin ? 'admin' : 'customer');

    return true;
  }

  // Đăng xuất
  Future<void> logout() async {
    _currentUser = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('user_id');
    await prefs.remove('user_role');
  }

  // Chuyển đổi role (cho demo)
  Future<void> switchRole() async {
    if (_currentUser == null) return;

    final newRole = _currentUser!.isAdmin ? UserRole.customer : UserRole.admin;
    _currentUser = _currentUser!.copyWith(
      role: newRole,
      name: newRole == UserRole.admin ? 'Admin User' : 'Nguyễn Văn A',
    );

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_role', newRole == UserRole.admin ? 'admin' : 'customer');
  }
}