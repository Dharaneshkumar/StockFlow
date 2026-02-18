import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models.dart';

class OrderDialog extends StatefulWidget {
  const OrderDialog({super.key});

  @override
  State<OrderDialog> createState() => _OrderDialogState();
}

class _OrderDialogState extends State<OrderDialog> {
  Product? _selectedProduct;
  int _quantity = 1;

  @override
  Widget build(BuildContext context) {
    final manager = context.read<InventoryManager>();

    return Center(
      child: Material(
        color: Colors.transparent,
        child: Container(
          width: 450,
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 40,
                offset: const Offset(0, 20),
              )
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Record Sale', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('Select product and quantity to deduct from stock.', style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 32),
              DropdownButtonFormField<Product>(
                value: _selectedProduct,
                decoration: InputDecoration(
                  labelText: 'Product',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  prefixIcon: const Icon(Icons.inventory_2_outlined),
                ),
                items: manager.products.map((p) {
                  return DropdownMenuItem(
                    value: p,
                    child: Text('${p.name} (${p.currentStock} left)'),
                  );
                }).toList(),
                onChanged: (val) => setState(() => _selectedProduct = val),
              ),
              const SizedBox(height: 20),
              TextFormField(
                decoration: InputDecoration(
                  labelText: 'Quantity',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  prefixIcon: const Icon(Icons.numbers_rounded),
                ),
                keyboardType: TextInputType.number,
                initialValue: '1',
                onChanged: (val) => _quantity = int.tryParse(val) ?? 1,
              ),
              const SizedBox(height: 32),
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF4F46E5),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: _selectedProduct != null && _selectedProduct!.currentStock >= _quantity
                          ? () {
                              manager.placeOrder(_selectedProduct!, _quantity);
                              Navigator.pop(context);
                            }
                          : null,
                      child: const Text('Complete Sale'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
