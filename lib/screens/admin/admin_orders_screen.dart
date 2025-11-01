import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../providers/cart_provider.dart';
import '../../models/order.dart';
import '../../services/notification_service.dart';
import '../order_detail_screen.dart';

// Màn hình quản lý đơn hàng (Admin)
class AdminOrdersScreen extends StatefulWidget {
  const AdminOrdersScreen({super.key});

  @override
  State<AdminOrdersScreen> createState() => _AdminOrdersScreenState();
}

class _AdminOrdersScreenState extends State<AdminOrdersScreen> {
  OrderStatus? _selectedStatus;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quản Lý Đơn Hàng'),
      ),
      body: Consumer<CartProvider>(
        builder: (context, cart, child) {
          final orders = _selectedStatus == null
              ? cart.orders
              : cart.orders.where((order) => order.status == _selectedStatus).toList();

          return Column(
            children: [
              // Filter
              Container(
                height: 60,
                color: Colors.white,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  children: [
                    _buildFilterChip('Tất cả', null, cart.orders.length),
                    _buildFilterChip(
                      'Chờ xử lý',
                      OrderStatus.pending,
                      cart.getOrderCountByStatus(OrderStatus.pending),
                    ),
                    _buildFilterChip(
                      'Đã xác nhận',
                      OrderStatus.confirmed,
                      cart.getOrderCountByStatus(OrderStatus.confirmed),
                    ),
                    _buildFilterChip(
                      'Đang chuẩn bị',
                      OrderStatus.preparing,
                      cart.getOrderCountByStatus(OrderStatus.preparing),
                    ),
                    _buildFilterChip(
                      'Đang giao',
                      OrderStatus.delivering,
                      cart.getOrderCountByStatus(OrderStatus.delivering),
                    ),
                    _buildFilterChip(
                      'Hoàn thành',
                      OrderStatus.delivered,
                      cart.getOrderCountByStatus(OrderStatus.delivered),
                    ),
                  ],
                ),
              ),

              const Divider(height: 1),

              // Danh sách đơn hàng
              Expanded(
                child: orders.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.inbox_outlined,
                              size: 80,
                              color: Colors.grey[300],
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Không có đơn hàng',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: orders.length,
                        itemBuilder: (context, index) {
                          return _buildAdminOrderCard(context, orders[index], cart);
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildFilterChip(String label, OrderStatus? status, int count) {
    final isSelected = _selectedStatus == status;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text('$label ($count)'),
        selected: isSelected,
        onSelected: (selected) {
          setState(() {
            _selectedStatus = selected ? status : null;
          });
        },
        selectedColor: const Color(0xFFFF6B35),
        backgroundColor: Colors.grey[200],
        labelStyle: TextStyle(
          color: isSelected ? Colors.white : Colors.black87,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildAdminOrderCard(BuildContext context, Order order, CartProvider cart) {
    final dateFormat = DateFormat('dd/MM/yyyy HH:mm');
    final statusColor = Color(
      int.parse(order.status.color.replaceFirst('#', '0xFF')),
    );

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: statusColor.withOpacity(0.3), width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 8,
          ),
        ],
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            ),
            child: Row(
              children: [
                Icon(Icons.receipt_long, color: statusColor),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        order.id,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        dateFormat.format(order.orderDate),
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: statusColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    order.status.displayText,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Body
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Thông tin đơn hàng
                Row(
                  children: [
                    Icon(Icons.location_on, size: 16, color: Colors.grey[600]),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        order.deliveryAddress,
                        style: TextStyle(fontSize: 13, color: Colors.grey[700]),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.shopping_bag, size: 16, color: Colors.grey[600]),
                    const SizedBox(width: 6),
                    Text(
                      '${order.totalItems} món',
                      style: TextStyle(fontSize: 13, color: Colors.grey[700]),
                    ),
                    const Spacer(),
                    Text(
                      '${order.totalAmount.toStringAsFixed(0)}₫',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFFF6B35),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Action buttons
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => OrderDetailScreen(order: order),
                            ),
                          );
                        },
                        icon: const Icon(Icons.visibility, size: 18),
                        label: const Text('Chi tiết'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFFFF6B35),
                          side: const BorderSide(color: Color(0xFFFF6B35)),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: order.status == OrderStatus.delivered ||
                                order.status == OrderStatus.cancelled
                            ? null
                            : () {
                                _showUpdateStatusDialog(context, order, cart);
                              },
                        icon: const Icon(Icons.update, size: 18),
                        label: const Text('Cập nhật'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFF6B35),
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showUpdateStatusDialog(BuildContext context, Order order, CartProvider cart) {
    // Xác định trạng thái tiếp theo
    OrderStatus? nextStatus;
    String? statusText;

    switch (order.status) {
      case OrderStatus.pending:
        nextStatus = OrderStatus.confirmed;
        statusText = 'Xác nhận đơn hàng';
        break;
      case OrderStatus.confirmed:
        nextStatus = OrderStatus.preparing;
        statusText = 'Bắt đầu chuẩn bị';
        break;
      case OrderStatus.preparing:
        nextStatus = OrderStatus.delivering;
        statusText = 'Giao cho shipper';
        break;
      case OrderStatus.delivering:
        nextStatus = OrderStatus.delivered;
        statusText = 'Hoàn thành đơn hàng';
        break;
      default:
        break;
    }

    if (nextStatus == null) return;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cập nhật trạng thái'),
        content: Text('$statusText?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Hủy'),
          ),
          ElevatedButton(
            onPressed: () {
              cart.updateOrderStatus(order.id, nextStatus!);
              NotificationService().notifyOrderStatusChanged(
                order.id,
                nextStatus.displayText,
              );
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Đã cập nhật: ${nextStatus.displayText}'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF6B35),
            ),
            child: const Text('Xác nhận'),
          ),
        ],
      ),
    );
  }
}