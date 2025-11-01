import 'food.dart';

// Model đại diện cho đơn hàng
class Order {
  final String id;
  final List<OrderItem> items;
  final double totalAmount;
  final DateTime orderDate;
  final OrderStatus status;
  final String deliveryAddress;

  Order({
    required this.id,
    required this.items,
    required this.totalAmount,
    required this.orderDate,
    required this.status,
    required this.deliveryAddress,
  });

  // Tính tổng số món trong đơn hàng
  int get totalItems {
    return items.fold(0, (sum, item) => sum + item.quantity);
  }
}

// Model cho từng món trong đơn hàng
class OrderItem {
  final Food food;
  final int quantity;
  final double priceAtTime; // Giá tại thời điểm đặt hàng

  OrderItem({
    required this.food,
    required this.quantity,
    required this.priceAtTime,
  });

  double get totalPrice => priceAtTime * quantity;
}

// Trạng thái đơn hàng
enum OrderStatus {
  pending,    // Đang chờ xác nhận
  confirmed,  // Đã xác nhận
  preparing,  // Đang chuẩn bị
  delivering, // Đang giao hàng
  delivered,  // Đã giao hàng
  cancelled,  // Đã hủy
}

// Extension để hiển thị text tiếng Việt
extension OrderStatusExtension on OrderStatus {
  String get displayText {
    switch (this) {
      case OrderStatus.pending:
        return 'Đang chờ xác nhận';
      case OrderStatus.confirmed:
        return 'Đã xác nhận';
      case OrderStatus.preparing:
        return 'Đang chuẩn bị';
      case OrderStatus.delivering:
        return 'Đang giao hàng';
      case OrderStatus.delivered:
        return 'Đã giao hàng';
      case OrderStatus.cancelled:
        return 'Đã hủy';
    }
  }

  // Màu sắc tương ứng với trạng thái
  String get color {
    switch (this) {
      case OrderStatus.pending:
        return '#FFA500'; // Orange
      case OrderStatus.confirmed:
        return '#4169E1'; // Royal Blue
      case OrderStatus.preparing:
        return '#FF6B35'; // Main color
      case OrderStatus.delivering:
        return '#9B59B6'; // Purple
      case OrderStatus.delivered:
        return '#27AE60'; // Green
      case OrderStatus.cancelled:
        return '#E74C3C'; // Red
    }
  }
}