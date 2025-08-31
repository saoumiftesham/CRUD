import 'dart:convert';
import 'package:crud/models/product.dart';
import 'package:flutter/material.dart';
import 'package:crud/ui/widgets/product_item.dart';
import 'package:http/http.dart';
import 'add_new_product_screen.dart';
import 'package:http/http.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  List<Product> productList = [];
  bool _getProductListInProgress = false;
  @override
  void initState(){
    super.initState();
    _getProductList();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title:const Text('Product List'),
        backgroundColor: Colors.blue,
        // actions: [
        //   IconButton(onPressed: (){
        //     _getProductList();
        //   } , icon: const Icon(Icons.refresh) )
        // ],
      ),
      body:RefreshIndicator(
        onRefresh: () async{
          _getProductList();
        },
        child: Visibility(
          visible: _getProductListInProgress == false,
          replacement: const Center(
              child:CircularProgressIndicator()
          ),
          child: ListView.builder(
            itemCount: productList.length,
            itemBuilder: (context,index){
              return  ProductItem(
                product: productList[index],
              );
            },
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: (){
          Navigator.pushNamed(context, AddNewProductScreen.name);
        },
        child: const Icon(Icons.add) ,
      ),
    );
  }

  Future<void> _getProductList() async{
    productList.clear();
    _getProductListInProgress = true;
    setState(() {});
    Uri uri = Uri.parse('https://crud.teamrabbil.com/api/v1/ReadProduct');
    Response response = await get(uri);
    print(response.statusCode);
    print(response.body);
    if(response.statusCode == 200){
      final decodedData = jsonDecode(response.body);
      print(decodedData['status']);
      for(Map<String,dynamic> p in decodedData['data']){
        Product product = Product(
          id: p['_id'],
          ProductName: p['ProductName'],
          ProductCode: p['ProductCode'],
          quantity: p['Qty'],
          unitPrice: p['UnitPrice'],
          image: p['Img'],
          totalPrice: p['TotalPrice'],
          createDate: p['CreatedDate'],
        );
        productList.add(product);
      }
    }
    _getProductListInProgress = false;
    setState(() {});
  }
}

