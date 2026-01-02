import 'package:flutter/material.dart';
import '../Model/product.dart';
import 'ProductDetail.dart';


class ProductCard extends StatelessWidget {
  final Productss P;

  const ProductCard({super.key, required this.P});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProductDetail( P: Productss()),
         ),
       );
      },
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  P.thumbnail ?? '',
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(height: 8),

            Row(
              children: [
                Expanded(
                  child: Text(
                    P.title ?? '',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Text('\$${P.price}'),
              ],
            ),

            Row(
              children: [
                Text(P.rating?.toString() ?? '0'),
                const Icon(Icons.star, color: Colors.amber, size: 16),
              ],
            ),

            Text(P.category ?? ''),
          ],
        ),
      ),
    );
  }
}


