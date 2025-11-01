import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/cart_item.dart';
import '../providers/cart_provider.dart';

// Widget hiển thị món ăn trong giỏ hàng
class CartItemWidget extends StatelessWidget {
  final CartItem cartItem;

  const CartItemWidget({super.key, required this.cartItem});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 6,
          ),
        ],
      ),
      child: Row(
        children: [
          // Hình ảnh món ăn
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              cartItem.food.imageUrl,
              width: 70,
              height: 70,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 70,
                  height: 70,
                  color: Colors.grey[300],
                  child: const Icon(Icons.fastfood),
                );
              },
            ),
          ),
          const SizedBox(width: 12),
          
          // Thông tin món ăn
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  cartItem.food.name,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  '${cartItem.food.price.toStringAsFixed(0)}₫',
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFFFF6B35),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          
          // Nút điều chỉnh số lượng
          Row(
            children: [
              // Nút giảm
              IconButton(
                onPressed: () {
                  context.read<CartProvider>().decreaseQuantity(cartItem.food.id);
                },
                icon: const Icon(Icons.remove_circle_outline),
                color: const Color(0xFFFF6B35),
                iconSize: 24,
              ),
              
              // Số lượng
              Text(
                '${cartItem.quantity}',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              
              // Nút tăng
              IconButton(
                onPressed: () {
                  context.read<CartProvider>().increaseQuantity(cartItem.food.id);
                },
                icon: const Icon(Icons.add_circle_outline),
                color: const Color(0xFFFF6B35),
                iconSize: 24,
              ),
            ],
          ),
        ],
      ),
    );
  }
}