import 'package:flutter/material.dart';
import '../models/order.dart';
import '../services/receipt_export_service.dart';

class ReceiptPage extends StatefulWidget {
  final Order order;

  const ReceiptPage({super.key, required this.order});

  @override
  State<ReceiptPage> createState() => _ReceiptPageState();
}

class _ReceiptPageState extends State<ReceiptPage> {
  final GlobalKey _receiptKey = GlobalKey();
  bool _busy = false;

  Order get order => widget.order;

  Future<void> _run(Future<String> Function(CapturedReceipt c) action) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      final captured = await ReceiptExportService.capture(_receiptKey);
      final message = await action(captured);
      if (!mounted) return;
      _snack(message, color: Colors.green);
    } catch (e) {
      if (!mounted) return;
      _snack('Failed: $e', color: Colors.red);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _snack(String msg, {Color? color}) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(msg), backgroundColor: color));
  }

  Widget _infoRow(String label, String value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 2),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 80,
          child: Text(label, style: const TextStyle(color: Colors.grey)),
        ),
        Expanded(child: Text(value)),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey.shade50,
      appBar: AppBar(
        title: const Text('Receipt'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Card(
          elevation: 4,
          clipBehavior: Clip.antiAlias,
          child: RepaintBoundary(
            key: _receiptKey,
            child: Container(
              color: Colors.white,
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Center(
                    child: Icon(Icons.receipt_long,
                        size: 40, color: Colors.indigo),
                  ),
                  const SizedBox(height: 8),
                  const Center(
                    child: Text(
                      'THREEA STORE',
                      style:
                      TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const Center(child: Text('Payment Receipt')),
                  const Divider(height: 28),
                  _infoRow('Invoice', order.id),
                  _infoRow('Date', order.formattedDate),
                  _infoRow('Customer', order.customerName),
                  if (order.customerEmail.isNotEmpty)
                    _infoRow('Email', order.customerEmail),
                  if (order.customerPhone.isNotEmpty)
                    _infoRow('Phone', order.customerPhone),
                  if (order.customerAddress.isNotEmpty)
                    _infoRow('Address', order.customerAddress),
                  const Divider(height: 28),
                  ...order.items.map(
                        (i) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  i.product.title,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w600),
                                ),
                                Text(
                                  '${i.quantity} x \$${i.product.price.toStringAsFixed(2)}',
                                  style: const TextStyle(color: Colors.grey),
                                ),
                              ],
                            ),
                          ),
                          Text('\$${i.subtotal.toStringAsFixed(2)}'),
                        ],
                      ),
                    ),
                  ),
                  const Divider(height: 28),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Items: ${order.itemCount}'),
                      Text(
                        'TOTAL  \$${order.total.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.indigo,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: Text(
                      'Thank you for shopping, ${order.customerName}!',
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontStyle: FontStyle.italic),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (_busy) ...[
                const LinearProgressIndicator(),
                const SizedBox(height: 8),
              ],
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _busy
                          ? null
                          : () => _run((c) => ReceiptExportService.saveJpg(
                        ReceiptExportService.toJpg(c.png),
                        order.id,
                      )),
                      icon: const Icon(Icons.image),
                      label: const Text('JPG'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _busy
                          ? null
                          : () => _run((c) async =>
                          ReceiptExportService.savePdf(
                            await ReceiptExportService.toPdf(c),
                            order.id,
                          )),
                      icon: const Icon(Icons.picture_as_pdf),
                      label: const Text('PDF'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _busy
                          ? null
                          : () => _run((c) => ReceiptExportService.shareJpg(
                        ReceiptExportService.toJpg(c.png),
                        order.id,
                      )),
                      icon: const Icon(Icons.share),
                      label: const Text('Share'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.check),
                  label: const Text('Done'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
