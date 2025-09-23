import 'package:flutter/material.dart';

class FoodDetailsBottomSheet extends StatelessWidget {
  final Map<String, dynamic> item;
  final VoidCallback onAddToCart;

  const FoodDetailsBottomSheet({
    super.key,
    required this.item,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item["name"],
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Image.asset(
            item["image"],
            height: 150,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          const SizedBox(height: 10),
          Text(
            "Price: \$${item["price"].toStringAsFixed(2)}",
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.red,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: List.generate(5, (index) {
              return Icon(
                Icons.star,
                color: index < item["stars"]
                    ? Colors.orange
                    : Colors.grey.shade300,
              );
            }),
          ),
          const SizedBox(height: 15),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF0036),
              minimumSize: const Size(double.infinity, 50),
            ),
            icon: const Icon(Icons.add_shopping_cart, color: Colors.white),
            label: const Text(
              "Add to Cart",
              style: TextStyle(color: Colors.white),
            ),
            onPressed: onAddToCart,
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}
