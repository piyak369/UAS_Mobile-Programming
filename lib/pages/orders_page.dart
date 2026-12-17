import 'package:flutter/material.dart';
import '../services/app_state.dart';
import 'receipt_page.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Orders'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: ListenableBuilder(
        listenable: AppState.instance,
        builder: (context, _) {
          final orders = AppState.instance.orders;

          if (orders.isEmpty) {
            return const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.receipt_long, size: 64, color: Colors.grey),
                  SizedBox(height: 12),
                  Text('No orders yet.'),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: orders.length,
            itemBuilder: (context, index) {
              final order = orders[index];
              return Card(
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Colors.indigo,
                    child: Icon(Icons.receipt, color: Colors.white),
                  ),
                  title: Text(order.id),
                  subtitle: Text(
                    '${order.formattedDate}\n${order.itemCount} item(s) • ${order.customerName}',
                  ),
                  isThreeLine: true,
                  trailing: Text(
                    '\$${order.total.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.indigo,
                    ),
                  ),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ReceiptPage(order: order),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
