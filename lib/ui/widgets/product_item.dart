import 'package:crud/models/product.dart';
import 'package:crud/ui/screens/update_product_screen.dart';
import 'package:flutter/material.dart';

class ProductItem extends StatelessWidget {
  const ProductItem({super.key,required this.product});

  final Product product;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      // leading: Image.network(product.image ?? '',width:40,),
      title:Text(product.ProductName ?? ''),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Product Code: ${product.ProductCode ?? ''}'),
          Text('Quantity: ${product.quantity ?? ''}'),
          Text('Price: ${product.unitPrice ?? ''}'),
          Text('Total Price: ${product.totalPrice ?? ''}'),
        ],
      ),
      trailing: Wrap(
        children: [
          IconButton(onPressed: () {
            //TODO: implement delete product
          }, icon: Icon(Icons.delete)),
          IconButton(onPressed: () {
            Navigator.pushNamed(
                context,
                UpdateProductScreen.name,
                arguments: product);
          }, icon: Icon(Icons.edit)),
        ],
      ),
    );
  }
}

