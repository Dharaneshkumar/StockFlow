import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models.dart';
import '../widgets/stat_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final manager = context.watch<InventoryManager>();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: StatCard(
                  title: 'Inventory Value',
                  value: '\$${(manager.totalStock * 25.5).toStringAsFixed(2)}',
                  trend: '+12.5%',
                  color: const Color(0xFF4F46E5),
                  icon: Icons.account_balance_wallet_rounded,
                ),
              ),
              const SizedBox(width: 24),
              Expanded(
                child: StatCard(
                  title: 'Active Orders',
                  value: manager.fulfilledOrders.toString(),
                  trend: '+5.2%',
                  color: const Color(0xFF10B981),
                  icon: Icons.local_shipping_rounded,
                ),
              ),
              const SizedBox(width: 24),
              Expanded(
                child: StatCard(
                  title: 'Low Stock Items',
                  value: manager.products.where((p) => p.currentStock < p.maxStock * 0.2).length.toString(),
                  trend: '-2',
                  color: const Color(0xFFF59E0B),
                  icon: Icons.warning_amber_rounded,
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 2,
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Stock Distribution',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 24),
                        ...manager.products.map((p) => _DashboardProgressBar(product: p)).toList(),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 24),
              Expanded(
                flex: 1,
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Recent Activity',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 20),
                        if (manager.orders.isEmpty)
                          const Center(child: Text('No recent activity', style: TextStyle(color: Colors.grey)))
                        else
                          ...manager.orders.take(5).map((o) => _ActivityItem(order: o)).toList(),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DashboardProgressBar extends StatelessWidget {
  final Product product;
  const _DashboardProgressBar({required this.product});

  @override
  Widget build(BuildContext context) {
    final ratio = product.currentStock / product.maxStock;
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        children: [
          Row(
            children: [
              Text(product.name, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
              const Spacer(),
              Text('${(ratio * 100).toInt()}%', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF4F46E5))),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: ratio,
              minHeight: 8,
              backgroundColor: const Color(0xFFF3F4F6),
              valueColor: AlwaysStoppedAnimation(ratio < 0.2 ? Colors.orange : const Color(0xFF4F46E5)),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActivityItem extends StatelessWidget {
  final Order order;
  const _ActivityItem({required this.order});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Container(
            height: 8,
            width: 8,
            decoration: const BoxDecoration(color: Color(0xFF4F46E5), shape: BoxShape.circle),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Order placed for ${order.product.name}',
                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                ),
                Text(
                  '${order.quantity} units • ${DateFormat('HH:mm').format(order.timestamp)}',
                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
