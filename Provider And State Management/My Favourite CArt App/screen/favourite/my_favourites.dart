import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/favourite_provider.dart';

class MyFavourites extends StatefulWidget {
  const MyFavourites({super.key});

  @override
  State<MyFavourites> createState() => _MyFavouritesState();
}

class _MyFavouritesState extends State<MyFavourites> {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<FavouriteItemProvider>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Center(child: Text('My Favourites')),
      ),
      body: provider.selecteditem.isEmpty
          ? Center(child: Text('No Favourite Items'))
          : ListView.builder(
        itemCount: provider.selecteditem.length,
        itemBuilder: (context, index) {
          int itemIndex = provider.selecteditem[index];

          return ListTile(
            onTap: () {
              provider.removeitems(itemIndex);
            },
            title: Text('Item ' + itemIndex.toString()),
            trailing: Icon(Icons.favorite, color: Colors.red),
          );
        },
      ),
    );
  }
}
