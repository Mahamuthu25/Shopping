import 'package:flutter/material.dart';

class detailscreen extends StatelessWidget {
  final String name;
  final int price;
  final int qty;
  final String image;

  const detailscreen({
    super.key,
    required this.name,
    required this.price,
    required this.qty,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(name),
      ),

      // 🔽 BUY NOW button bottom-la
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12),
        child: SizedBox(
          height: 50,
          width: double.infinity,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.purple,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () {
              // later → payment / order screen
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Buy Now clicked")),
              );
            },
            child: const Text(
              "BUY NOW",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔹 PRODUCT IMAGE
            Image.network(
              image,
              height: 350,
              width: double.infinity,
              fit: BoxFit.cover,
            ),

            const SizedBox(height: 16),

            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 🔹 PRODUCT NAME
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  // 🔹 PRICE
                  Text(
                    "₹$price",
                    style: const TextStyle(
                      fontSize: 20,
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  // 🔹 QTY
                  Text(
                    "Quantity: $qty",
                    style: const TextStyle(fontSize: 16),
                  ),

                  const SizedBox(height: 16),

                  // 🔹 PRODUCT CONTEXT / DESCRIPTION
                  const Text(
                    "Product Details",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    "$name is a high quality product made with premium materials. "
                    "It is durable, stylish, and perfect for daily use. "
                    "This product offers great value for money and excellent performance.",
                    style: const TextStyle(
                      fontSize: 15,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
