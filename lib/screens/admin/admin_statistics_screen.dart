import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../providers/cart_provider.dart';
import '../../models/order.dart';

// Màn hình thống kê (Admin)
class AdminStatisticsScreen extends StatelessWidget {
  const AdminStatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Thống Kê'),
      ),
      body: Consumer<CartProvider>(
        builder: (context, cart, child) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Biểu đồ trạng thái đơn hàng
                const Text(
                  'Trạng thái đơn hàng',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                _buildOrderStatusChart(cart),

                const SizedBox(height: 32),

                // Doanh thu theo trạng thái
                const Text(
                  'Doanh thu',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                _buildRevenueStats(cart),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildOrderStatusChart(CartProvider cart) {
    final pending = cart.getOrderCountByStatus(OrderStatus.pending);
    final confirmed = cart.getOrderCountByStatus(OrderStatus.confirmed);
    final preparing = cart.getOrderCountByStatus(OrderStatus.preparing);
    final delivering = cart.getOrderCountByStatus(OrderStatus.delivering);
    final delivered = cart.getOrderCountByStatus(OrderStatus.delivered);
    final cancelled = cart.getOrderCountByStatus(OrderStatus.cancelled);

    final total = pending + confirmed + preparing + delivering + delivered + cancelled;

    if (total == 0) {
      return Container(
        height: 250,
        alignment: Alignment.center,
        child: const Text('Chưa có dữ liệu'),
      );
    }

    return Container(
      height: 250,
      padding: const EdgeInsets.all(16),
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
      child: PieChart(
        PieChartData(
          sections: [
            if (pending > 0)
              PieChartSectionData(
                value: pending.toDouble(),
                title: '$pending',
                color: Colors.orange,
                radius: 50,
                titleStyle: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            if (confirmed > 0)
              PieChartSectionData(
                value: confirmed.toDouble(),
                title: '$confirmed',
                color: Colors.blue,
                radius: 50,
                titleStyle: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            if (preparing > 0)
              PieChartSectionData(
                value: preparing.toDouble(),
                title: '$preparing',
                color: const Color(0xFFFF6B35),
                radius: 50,
                titleStyle: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            if (delivering > 0)
              PieChartSectionData(
                value: delivering.toDouble(),
                title: '$delivering',
                color: Colors.purple,
                radius: 50,
                titleStyle: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            if (delivered > 0)
              PieChartSectionData(
                value: delivered.toDouble(),
                title: '$delivered',
                color: Colors.green,
                radius: 50,
                titleStyle: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            if (cancelled > 0)
              PieChartSectionData(
                value: cancelled.toDouble(),
                title: '$cancelled',
                color: Colors.red,
                radius: 50,
                titleStyle: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
          ],
          centerSpaceRadius: 40,
          sectionsSpace: 2,
        ),
      ),
    );
  }

  Widget _buildRevenueStats(CartProvider cart) {
    final totalRevenue = cart.orders
        .where((order) => order.status == OrderStatus.delivered)
        .fold(0.0, (sum, order) => sum + order.totalAmount);

    final pendingRevenue = cart.orders
        .where((order) =>
            order.status != OrderStatus.delivered &&
            order.status != OrderStatus.cancelled)
        .fold(0.0, (sum, order) => sum + order.totalAmount);

    return Container(
      padding: const EdgeInsets.all(16),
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
      child: Column(
        children: [
          _buildRevenueRow(
            'Doanh thu đã hoàn thành',
            totalRevenue,
            Colors.green,
            Icons.check_circle,
          ),
          const Divider(height: 24),
          _buildRevenueRow(
            'Doanh thu đang xử lý',
            pendingRevenue,
            Colors.orange,
            Icons.pending,
          ),
          const Divider(height: 24),
          _buildRevenueRow(
            'Tổng doanh thu',
            totalRevenue + pendingRevenue,
            const Color(0xFFFF6B35),
            Icons.attach_money,
          ),
        ],
      ),
    );
  }

  Widget _buildRevenueRow(String label, double amount, Color color, IconData icon) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${amount.toStringAsFixed(0)}₫',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}