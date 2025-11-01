import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/order.dart';
import '../providers/cart_provider.dart';
import '../widgets/custom_button.dart';
import 'package:intl/intl.dart';

// Màn hình chi tiết đơn hàng
class OrderDetailScreen extends StatelessWidget {
  final Order order;

  const OrderDetailScreen({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('dd/MM/yyyy HH:mm');
    final statusColor = Color(
      int.parse(order.status.color.replaceFirst('#', '0xFF')),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chi Tiết Đơn Hàng'),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header với trạng thái
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.1),
                border: Border(
                  bottom: BorderSide(color: Colors.grey[200]!),
                ),
              ),
              child: Column(
                children: [
                  Icon(
                    _getStatusIcon(order.status),
                    size: 60,
                    color: statusColor,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    order.status.displayText,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: statusColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Đơn hàng #${order.id}',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),

            // Thông tin đơn hàng
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Thời gian đặt hàng
                  _buildInfoRow(
                    Icons.access_time,
                    'Thời gian đặt',
                    dateFormat.format(order.orderDate),
                  ),
                  const SizedBox(height: 12),

                  // Địa chỉ giao hàng
                  _buildInfoRow(
                    Icons.location_on,
                    'Địa chỉ giao hàng',
                    order.deliveryAddress,
                  ),
                  const SizedBox(height: 12),

                  // Số lượng món
                  _buildInfoRow(
                    Icons.shopping_bag,
                    'Số lượng món',
                    '${order.totalItems} món',
                  ),

                  const Divider(height: 32),

                  // Danh sách món ăn
                  const Text(
                    'Món ăn đã đặt',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2D3142),
                    ),
                  ),
                  const SizedBox(height: 16),

                  ...order.items.map((item) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.grey[50],
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey[200]!),
                      ),
                      child: Row(
                        children: [
                          // Hình ảnh
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              item.food.imageUrl,
                              width: 60,
                              height: 60,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  width: 60,
                                  height: 60,
                                  color: Colors.grey[300],
                                  child: const Icon(Icons.fastfood),
                                );
                              },
                            ),
                          ),
                          const SizedBox(width: 12),

                          // Thông tin món
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.food.name,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${item.priceAtTime.toStringAsFixed(0)}₫ x ${item.quantity}',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // Tổng giá
                          Text(
                            '${item.totalPrice.toStringAsFixed(0)}₫',
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFFF6B35),
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),

                  const Divider(height: 32),

                  // Thông tin thanh toán
                  const Text(
                    'Chi tiết thanh toán',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2D3142),
                    ),
                  ),
                  const SizedBox(height: 16),

                  _buildPaymentRow('Tổng tiền món', order.totalAmount),
                  const SizedBox(height: 8),
                  _buildPaymentRow('Phí giao hàng', 0, isDiscount: true),
                  const SizedBox(height: 8),
                  _buildPaymentRow('Giảm giá', 0, isDiscount: true),

                  const Divider(height: 24),

                  _buildPaymentRow(
                    'Tổng thanh toán',
                    order.totalAmount,
                    isFinal: true,
                  ),

                  const SizedBox(height: 24),

                  // Nút hành động
                  if (order.status == OrderStatus.pending ||
                      order.status == OrderStatus.confirmed)
                    CustomButton(
                      text: 'Hủy đơn hàng',
                      icon: Icons.cancel,
                      color: Colors.red,
                      onPressed: () {
                        _showCancelDialog(context);
                      },
                      width: double.infinity,
                    ),

                  if (order.status == OrderStatus.delivered)
                    CustomButton(
                      text: 'Đặt lại đơn hàng',
                      icon: Icons.refresh,
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Tính năng đang phát triển'),
                          ),
                        );
                      },
                      width: double.infinity,
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget hiển thị thông tin dạng row
  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: const Color(0xFFFF6B35)),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF2D3142),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Widget hiển thị thông tin thanh toán
  Widget _buildPaymentRow(String label, double amount,
      {bool isDiscount = false, bool isFinal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isFinal ? 16 : 14,
            fontWeight:isFinal ? FontWeight.bold : FontWeight.normal,
color: isFinal ? const Color(0xFF2D3142) : Colors.grey[700],
),
),
Text(
isDiscount && amount == 0
? 'Miễn phí'
: '${amount.toStringAsFixed(0)}₫',
style: TextStyle(
fontSize: isFinal ? 20 : 14,
fontWeight: isFinal ? FontWeight.bold : FontWeight.w600,
color: isFinal
? const Color(0xFFFF6B35)
: isDiscount
? Colors.green[600]
: Colors.grey[700],
),
),
],
);
}
// Icon tương ứng với trạng thái
IconData _getStatusIcon(OrderStatus status) {
switch (status) {
case OrderStatus.pending:
return Icons.schedule;
case OrderStatus.confirmed:
return Icons.check_circle_outline;
case OrderStatus.preparing:
return Icons.restaurant;
case OrderStatus.delivering:
return Icons.delivery_dining;
case OrderStatus.delivered:
return Icons.check_circle;
case OrderStatus.cancelled:
return Icons.cancel;
}
}
// Dialog xác nhận hủy đơn
void _showCancelDialog(BuildContext context) {
showDialog(
context: context,
builder: (context) => AlertDialog(
title: const Text('Hủy đơn hàng'),
content: const Text(
'Bạn có chắc chắn muốn hủy đơn hàng này không?',
),
actions: [
TextButton(
onPressed: () => Navigator.pop(context),
child: const Text('Không'),
),
TextButton(
onPressed: () {
context.read<CartProvider>().cancelOrder(order.id);
Navigator.pop(context); // Đóng dialog
Navigator.pop(context); // Quay lại màn hình trước
ScaffoldMessenger.of(context).showSnackBar(
const SnackBar(
content: Text('Đã hủy đơn hàng thành công'),
backgroundColor: Colors.red,
),
);
},
child: const Text(
'Hủy đơn',
style: TextStyle(color: Colors.red),
),
),
],
),
);
}
}
