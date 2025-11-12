import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:cafe_cintanya_disini/core/theme/app_colors.dart';
import 'package:cafe_cintanya_disini/data/models/cart_item.dart';

class CartPage extends ConsumerWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartItems = <CartItem>[
      CartItem(id: 1, menuId: 1, name: "Cappuccino", quantity: 2, price: 25000),
      CartItem(id: 2, menuId: 2, name: "Croissant", quantity: 1, price: 20000),
    ]; // simulasi

    final total =
        cartItems.fold(0.0, (sum, e) => sum + (e.price * e.quantity));

    return Scaffold(
      appBar: AppBar(title: const Text('Keranjang')),
      body: cartItems.isEmpty
          ? const Center(child: Text('Keranjang kosong'))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cartItems.length,
                    itemBuilder: (context, i) {
                      final item = cartItems[i];
                      return ListTile(
                        leading: const Icon(Icons.local_cafe_outlined),
                        title: Text(item.name),
                        subtitle: Text('x${item.quantity}'),
                        trailing: Text(
                            'Rp ${(item.price * item.quantity).toStringAsFixed(0)}'),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Total:',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16)),
                          Text('Rp ${total.toStringAsFixed(0)}',
                              style: const TextStyle(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18)),
                        ],
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () => context.push('/booking_form'),
                          child: const Text('Lanjut ke Pemesanan'),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
