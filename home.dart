import 'package:flutter/material.dart';
import 'receipt.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final burgerController = TextEditingController();
  final friesController = TextEditingController();
  final tacoController = TextEditingController();
  final sodaController = TextEditingController();

  int burgerPrice = 120;
  int friesPrice = 50;
  int tacoPrice = 85;
  int sodaPrice = 40;

  double subtotal = 0;
  double tax = 0;
  double total = 0;

  void calculateTotal() {

    int burgerQty = int.tryParse(burgerController.text) ?? 0;
    int friesQty = int.tryParse(friesController.text) ?? 0;
    int tacoQty = int.tryParse(tacoController.text) ?? 0;
    int sodaQty = int.tryParse(sodaController.text) ?? 0;

    double burgerTotal = burgerQty * burgerPrice.toDouble();
    double friesTotal = friesQty * friesPrice.toDouble();
    double tacoTotal = tacoQty * tacoPrice.toDouble();
    double sodaTotal = sodaQty * sodaPrice.toDouble();

    setState(() {
      subtotal = burgerTotal + friesTotal + tacoTotal + sodaTotal;
      tax = subtotal * 0.12;
      total = subtotal + tax;
    });
  }

  Widget foodItem(String name, int price, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("$name  ₱$price"),
        TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            hintText: "Enter qty",
          ),
        ),
        const SizedBox(height: 10)
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("ByteBurger Menu"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            foodItem("Burger", burgerPrice, burgerController),
            foodItem("Fries", friesPrice, friesController),
            foodItem("Taco", tacoPrice, tacoController),
            foodItem("Soda", sodaPrice, sodaController),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: calculateTotal,
              child: const Text("Compute Total"),
            ),

            const SizedBox(height: 20),

            Text("Subtotal: ₱${subtotal.toStringAsFixed(2)}"),
            Text("Tax (12%): ₱${tax.toStringAsFixed(2)}"),
            Text(
              "TOTAL: ₱${total.toStringAsFixed(2)}",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                calculateTotal();

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ReceiptScreen(
                      burgerQty: int.tryParse(burgerController.text) ?? 0,
                      friesQty: int.tryParse(friesController.text) ?? 0,
                      tacoQty: int.tryParse(tacoController.text) ?? 0,
                      sodaQty: int.tryParse(sodaController.text) ?? 0,
                      subtotal: subtotal,
                      tax: tax,
                      total: total,
                    ),
                  ),
                );
              },
              child: const Text("Place Order"),
            )
          ],
        ),
      ),
    );
  }
}