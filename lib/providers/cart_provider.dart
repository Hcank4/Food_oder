import 'package:flutter/material.dart';
import '../models/food.dart';
import '../models/cart_item.dart';
import '../models/order.dart';
import '../services/notification_service.dart';
// Provider quản lý giỏ hàng và lịch sử đơn hàng
class CartProvider extends ChangeNotifier {
  // Danh sách các món trong giỏ hàng
  final List<CartItem> _items = [];
  
  // Danh sách lịch sử đơn hàng
  final List<Order> _orders = [];

  List<CartItem> get items => _items;
  List<Order> get orders => _orders.reversed.toList(); // Đơn mới nhất lên đầu

  // Tính tổng số lượng món trong giỏ
  int get itemCount {
    return _items.fold(0, (sum, item) => sum + item.quantity);
  }

  // Tính tổng tiền
  double get totalAmount {
    return _items.fold(0.0, (sum, item) => sum + item.totalPrice);
  }

  // Thêm món vào giỏ hàng
  void addItem(Food food) {
    // Kiểm tra xem món đã có trong giỏ chưa
    final existingIndex = _items.indexWhere((item) => item.food.id == food.id);

    if (existingIndex >= 0) {
      // Nếu đã có, tăng số lượng
      _items[existingIndex].quantity++;
    } else {
      // Nếu chưa có, thêm món mới
      _items.add(CartItem(food: food));
    }

    notifyListeners(); // Thông báo cho các widget lắng nghe
  }

  // Xóa món khỏi giỏ hàng
  void removeItem(String foodId) {
    _items.removeWhere((item) => item.food.id == foodId);
    notifyListeners();
  }

  // Tăng số lượng món
  void increaseQuantity(String foodId) {
    final item = _items.firstWhere((item) => item.food.id == foodId);
    item.quantity++;
    notifyListeners();
  }

  // Giảm số lượng món
  void decreaseQuantity(String foodId) {
    final item = _items.firstWhere((item) => item.food.id == foodId);
    if (item.quantity > 1) {
      item.quantity--;
    } else {
      removeItem(foodId);
    }
    notifyListeners();
  }

  // Xóa toàn bộ giỏ hàng
  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  // ===== CHỨC NĂNG MỚI: QUẢN LÝ ĐƠN HÀNG =====
  
  // Tạo đơn hàng mới từ giỏ hàng hiện tại
Order createOrder(String deliveryAddress) {
  if (_items.isEmpty) {
    throw Exception('Giỏ hàng trống');
  }

  final orderItems = _items.map((cartItem) {
    return OrderItem(
      food: cartItem.food,
      quantity: cartItem.quantity,
      priceAtTime: cartItem.food.price,
    );
  }).toList();

  final order = Order(
    id: 'ORD${DateTime.now().millisecondsSinceEpoch}',
    items: orderItems,
    totalAmount: totalAmount,
    orderDate: DateTime.now(),
    status: OrderStatus.pending,
    deliveryAddress: deliveryAddress,
  );

  _orders.add(order);

  // THÊM MỚI: Gửi notification khi đặt hàng
  NotificationService().notifyOrderPlaced(order.id, order.totalAmount);

  clearCart();
  notifyListeners();
  return order;
}

  // Cập nhật trạng thái đơn hàng (dùng để demo)
  void updateOrderStatus(String orderId, OrderStatus newStatus) {
  final orderIndex = _orders.indexWhere((order) => order.id == orderId);
  if (orderIndex >= 0) {
    final order = _orders[orderIndex];
    _orders[orderIndex] = Order(
      id: order.id,
      items: order.items,
      totalAmount: order.totalAmount,
      orderDate: order.orderDate,
      status: newStatus,
      deliveryAddress: order.deliveryAddress,
    );
    
    // THÊM MỚI: Gửi notification khi thay đổi trạng thái
    NotificationService().notifyOrderStatusChanged(orderId, newStatus.displayText);
    
    notifyListeners();
  }
}

  // Hủy đơn hàng
  void cancelOrder(String orderId) {
    updateOrderStatus(orderId, OrderStatus.cancelled);
  }

  // Lấy đơn hàng theo ID
  Order? getOrderById(String orderId) {
    try {
      return _orders.firstWhere((order) => order.id == orderId);
    } catch (e) {
      return null;
    }
  }

  // Đếm số đơn hàng theo trạng thái
  int getOrderCountByStatus(OrderStatus status) {
    return _orders.where((order) => order.status == status).length;
  }
}