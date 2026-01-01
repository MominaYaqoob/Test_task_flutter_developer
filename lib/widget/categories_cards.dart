import 'package:flutter/material.dart';
import '../Model/Categories.dart';
import '../settings/color_settings.dart';

class categoriesCard extends StatelessWidget {
  final Categories product;

  const categoriesCard({Key? key, required this.product}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
      child:Stack(
        children: [
            Center(
              child: Image.network(
                       'https://cdn.dummyjson.com/product-images/mens-watches/brown-leather-belt-watch/thumbnail.webp',
                       fit: BoxFit.cover,
                    ),
            ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                   product.name!,
                   textAlign: TextAlign.center,
                   style: TextStyle(
                    fontSize: 12,
                     color: AppColors.black,
                     fontWeight: FontWeight.bold,
                  ),
                      ////Image.network(product.url ?? '', fit: BoxFit.cover),

              )),
          ),
        ],

      )
    );
  }
}
//  Image.network(
//         'https://cdn.dummyjson.com/product-images/mens-watches/brown-leather-belt-watch/thumbnail.webp',
//         fit: BoxFit.cover,
//       ),
//Align(
//               alignment: Alignment.bottomLeft,
//               child: Text(
//                  product.name!,
//                  textAlign: TextAlign.center,
//                  style: TextStyle(
//                   fontSize: 12,
//                    color: AppColors.black,
//                    fontWeight: FontWeight.bold,
//                 ),
//                     ////Image.network(product.url ?? '', fit: BoxFit.cover),
//               ),
//
//
//             )),
