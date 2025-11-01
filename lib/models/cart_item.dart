import 'food.dart';

// Model đại diện cho món ăn trong giỏ hàng
class CartItem {
  final Food food;
  int quantity;

  CartItem({
    required this.food,
    this.quantity = 1,
  });

  // Tính tổng giá của món ăn này trong giỏ
  double get totalPrice => food.price * quantity;
}