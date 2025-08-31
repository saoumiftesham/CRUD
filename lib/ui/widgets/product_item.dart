import 'package:crud/ui/screens/update_product_screen.dart';
import 'package:flutter/material.dart';

class ProductItem extends StatelessWidget {
  const ProductItem({super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Image.network('https://adminapi.applegadgetsbd.com/storage/media/large/1542-52390.jpg'),
      title:Text('Product name'),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Product Code: #CODE'),
          Text('Quantity: 12'),
          Text('Price: 1234'),
          Text('Total Price: 12345'),
        ],
      ),
      trailing: Wrap(
        children: [
          IconButton(onPressed: () {}, icon: Icon(Icons.delete)),
          IconButton(onPressed: () {
            Navigator.pushNamed(context, UpdateProductScreen.name);
          }, icon: Icon(Icons.edit)),
        ],
      ),
    );
  }
}