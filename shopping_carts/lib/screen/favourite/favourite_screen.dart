import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopping_carts/providers/favourite_provider.dart';
import 'package:shopping_carts/screen/favourite/my_favourites.dart';

class FavouriteScreen extends StatefulWidget {
  const FavouriteScreen({super.key});

  @override
  State<FavouriteScreen> createState() => _FavouriteScreenState();
}

class _FavouriteScreenState extends State<FavouriteScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Center(child: Text('Favourite App')),
        actions: [
          InkWell(
              onTap: () {
                Navigator.push(
                    context, MaterialPageRoute(builder: (context) => MyFavourites()));
              },
              child: Icon(Icons.favorite)),
          SizedBox(width: 20),
        ],
      ),
      body: Consumer<FavouriteItemProvider>(
        builder: (context, value, child) {
          return ListView.builder(
            itemCount: 100,
            itemBuilder: (context, index) {
              bool isSelected = value.selecteditem.contains(index);
              return ListTile(
                onTap: () {
                  if (isSelected) {
                    value.removeitems(index);
                  } else {
                    value.additems(index);
                  }
                },
                title: Text('Item ' + index.toString()),
                trailing: Icon(
                    isSelected ? Icons.favorite : Icons.favorite_border_outlined),
              );
            },
          );
        },
      ),
    );
  }
}
