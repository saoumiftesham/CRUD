import 'package:flutter/material.dart';
import 'package:crud/ui/widgets/product_item.dart';
import 'add_new_product_screen.dart';

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title:const Text('Product List'),
        backgroundColor: Colors.blue,
      ),
      body:ListView.builder(
          itemCount: 10,
          itemBuilder: (context,index){
            return const ProductItem();
      },
      ),
      floatingActionButton: FloatingActionButton(
          onPressed: (){
            Navigator.pushNamed(context, AddNewProductScreen.name);
          },
          child: const Icon(Icons.add) ,
      ),
    );
  }
}



