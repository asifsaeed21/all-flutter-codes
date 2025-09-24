import 'package:sqflite/sqflite.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart';
import 'dart:io' as io;
import 'package:shopping_carts/card_model.dart';

class DBHelper {
  static Database? _db;

  Future<Database?> get db async {
    if (_db != null) {
      return _db!;
    }
    _db = await initDatabase();
  }

  // Initialize the database
  initDatabase() async {
    io.Directory documentDirectory = await getApplicationDocumentsDirectory();
    String path = join(documentDirectory.path, 'cart.db');
    var db = await openDatabase(path, version: 1, onCreate: _onCreate);
    return db;
  }

  // Create the cart table
  _onCreate(Database db, int version) async {
    await db.execute(
        'CREATE TABLE cart (id INTEGER PRIMARY KEY, productId VARCHAR UNIQUE, productName TEXT, initialPrice INTEGER, productPrice INTEGER, quantity INTEGER, unitTag TEXT, image TEXT)');
  }

  // Insert new cart item
  Future<Cart> insert(Cart cart) async {
    var dbclient = await db;
    await dbclient!.insert('cart', cart.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);  // Handle conflict if productId already exists
    return cart;
  }

  // Get list of all cart items
  Future<List<Cart>> getCartList() async {
    var dbclient = await db;
    final List<Map<String, Object?>> queryResult = await dbclient!.query('cart');
    return queryResult.map((e) => Cart.fromMap(e)).toList();
  }

  // Delete item from cart by productId
  Future<void> deleteItem(int productId) async {
    var dbclient = await db;
    await dbclient!.delete('cart', where: 'productId = ?', whereArgs: [productId]);
  }

  // Update quantity of an item in the cart
  Future<void> updateQuantity(int productId, int newQuantity) async {
    var dbclient = await db;
    await dbclient!.update(
      'cart',
      {'quantity': newQuantity},
      where: 'productId = ?',
      whereArgs: [productId],
    );
  }

  // Update the price of the item based on quantity change
  Future<void> updateItemPrice(int productId, int newQuantity, int price) async {
    var dbclient = await db;
    int newPrice = price * newQuantity;
    await dbclient!.update(
      'cart',
      {'quantity': newQuantity, 'productPrice': newPrice},
      where: 'productId = ?',
      whereArgs: [productId],
    );
  }
}
