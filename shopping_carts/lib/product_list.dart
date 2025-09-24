import 'package:flutter/material.dart';
import 'package:badges/badges.dart' as badges;
import 'package:provider/provider.dart';
import 'package:shopping_carts/card_model.dart';
import 'package:shopping_carts/cart_provider.dart';
import 'package:shopping_carts/cart_screen.dart';
import 'package:shopping_carts/db_helper.dart';

class ProductList extends StatefulWidget {
  const ProductList({super.key});

  @override
  State<ProductList> createState() => _ProductListState();
}

class _ProductListState extends State<ProductList> {
  DBHelper? dbHelper = DBHelper();

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () {
      Provider.of<CartProvider>(context, listen: false).getCounter();
    });
  }

  List<String> productName = [
    'Mango', 'Orange', 'Grapes', 'Banana', 'Cherry', 'Peach', 'Mixed Fruit Basket',
    'Mango 2', 'Orange 2', 'Grapes 2', 'Banana 2', 'Cherry 2', 'Peach 2', 'Mixed Fruit Basket 2',
  ];

  List<String> productUnit = [
    'KG', 'Dozen', 'KG', 'Dozen', 'KG', 'KG', 'KG',
    'KG', 'Dozen', 'KG', 'Dozen', 'KG', 'KG', 'KG',
  ];

  List<int> productPrice = [
    10, 20, 30, 40, 50, 60, 70,
    10, 20, 30, 40, 50, 60, 70,
  ];

  List<String> productImage = [
    'https://picsum.photos/id/157/200/200', 'https://picsum.photos/id/155/200/200',
    'https://picsum.photos/id/165/200/200', 'https://picsum.photos/id/292/200/200',
    'https://picsum.photos/id/102/200/200', 'https://picsum.photos/id/328/200/200',
    'https://picsum.photos/id/131/200/200', 'https://picsum.photos/id/157/200/200',
    'https://picsum.photos/id/155/200/200', 'https://picsum.photos/id/165/200/200',
    'https://picsum.photos/id/292/200/200', 'https://picsum.photos/id/102/200/200',
    'https://picsum.photos/id/328/200/200', 'https://picsum.photos/id/131/200/200',
  ];

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text('Product List'),
        centerTitle: true,
        actions: [
          InkWell(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => CartScreen()));
            },
            child: Padding(
              padding: const EdgeInsets.only(right: 20),
              child: Consumer<CartProvider>(
                builder: (context, value, child) {
                  return badges.Badge(
                    badgeContent: Text(
                      value.getCounter().toString(),
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                    child: const Icon(Icons.shopping_bag_outlined, size: 28),
                  );
                },
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: productName.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        SizedBox(
                          width: 80,
                          height: 80,
                          child: Image.network(
                            productImage[index],
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) => const Icon(Icons.image_not_supported, size: 50),
                            loadingBuilder: (context, child, loadingProgress) =>
                            loadingProgress == null ? child : const CircularProgressIndicator(),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                productName[index],
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${productPrice[index]} USD per ${productUnit[index]}',
                                style: const TextStyle(fontSize: 14),
                              ),
                            ],
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            dbHelper!.insert(Cart(
                              id: index,
                              productID: index.toString(),
                              productName: productName[index],
                              productPrice: productPrice[index],
                              quantity: 1,
                              unitTag: productUnit[index],
                              image: productImage[index],
                              initialPrice: productPrice[index],
                            )).then((value) {
                              print('Product is Added to Cart');
                              cart.addTotalPrice(productPrice[index].toDouble());
                              cart.addCounter();
                            }).catchError((error) {
                              print(error.toString());
                            });
                          },
                          child: const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Icon(Icons.add_shopping_cart),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
