import 'package:flutter/material.dart';

class ReceiptScreen extends StatelessWidget {

  final int burgerQty;
  final int friesQty;
  final int tacoQty;
  final int sodaQty;

  final double subtotal;
  final double tax;
  final double total;

  const ReceiptScreen({
    super.key,
    required this.burgerQty,
    required this.friesQty,
    required this.tacoQty,
    required this.sodaQty,
    required this.subtotal,
    required this.tax,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {

    double burgerPrice = 120;
    double friesPrice = 50;
    double tacoPrice = 85;
    double sodaPrice = 40;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Order Receipt"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              "Thank you for ordering!",
              style: TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 20),

            Text("Burger: $burgerQty x ₱$burgerPrice = ₱${burgerQty * burgerPrice}"),
            Text("Fries: $friesQty x ₱$friesPrice = ₱${friesQty * friesPrice}"),
            Text("Taco: $tacoQty x ₱$tacoPrice = ₱${tacoQty * tacoPrice}"),
            Text("Soda: $sodaQty x ₱$sodaPrice = ₱${sodaQty * sodaPrice}"),

            const SizedBox(height: 20),

            Text("Subtotal: ₱${subtotal.toStringAsFixed(2)}"),
            Text("Tax (12%): ₱${tax.toStringAsFixed(2)}"),
            Text(
              "TOTAL: ₱${total.toStringAsFixed(2)}",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Go Back"),
            )
          ],
        ),
      ),
    );
  }
}