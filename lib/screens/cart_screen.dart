import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../widgets/cart_item_widget.dart';
import '../widgets/custom_button.dart';
import 'payment_qr_screen.dart';

// Màn hình giỏ hàng
class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Giỏ hàng'),
        backgroundColor: Colors.deepOrange,
      ),
      body: cart.items.isEmpty
          ? const Center(child: Text('Giỏ hàng trống'))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cart.items.length,
                    itemBuilder: (context, index) {
                      return CartItemWidget(
                        cartItem: cart.items[index], 
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Tổng cộng: ${cart.totalAmount.toStringAsFixed(0)}đ',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      CustomButton(
                        text: 'Thanh toán',
                        onPressed: () => _showAddressDialog(context, cart),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}

// Hàm hiển thị hộp thoại nhập địa chỉ
void _showAddressDialog(BuildContext context, CartProvider cart) {
  final TextEditingController addressController = TextEditingController(
    text: '123 Nguyễn Văn Linh, Quận 7, TP.HCM',
  );

  showDialog(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: const Text('Địa chỉ giao hàng'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: addressController,
            decoration: InputDecoration(
              labelText: 'Nhập địa chỉ giao hàng',
              prefixIcon: const Icon(Icons.location_on),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            maxLines: 3,
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext),
          child: const Text('Hủy'),
        ),
        TextButton(
          onPressed: () async {
            if (addressController.text.trim().isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Vui lòng nhập địa chỉ giao hàng'),
                  backgroundColor: Colors.red,
                ),
              );
              return;
            }

            try {
              final order = cart.createOrder(addressController.text.trim());
              Navigator.pop(dialogContext);

              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => PaymentQRScreen(order: order),
                ),
              );

              if (result == true && context.mounted) {
                Navigator.pop(context);
              }
            } catch (e) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Lỗi: ${e.toString()}'),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
          child: const Text('Tiếp tục'),
        ),
      ],
    ),
  );
}
