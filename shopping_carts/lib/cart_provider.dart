import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shopping_carts/db_helper.dart';
import 'card_model.dart';

class CartProvider with ChangeNotifier {
  DBHelper db = DBHelper();
  int _counter = 0;
  int get counter => _counter;
  double _totalPrice = 0;
  double get totalPrice => _totalPrice;

  late Future<List<Cart>> _cart;
  Future<List<Cart>> get cart => _cart;

  // Fetch cart data from the database
  Future<List<Cart>> getData() async {
    _cart = db.getCartList();
    return _cart;
  }

  // Save cart data to shared preferences
  void _setPrefItem() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setInt('cart_item', _counter);
    prefs.setDouble('total_price', _totalPrice);
    notifyListeners();
  }

  // Get saved cart data from shared preferences
  void _getPrefItem() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    _counter = prefs.getInt('cart_item') ?? 0;
    _totalPrice = prefs.getDouble('total_price') ?? 0.0;
    notifyListeners();
  }

  // Add product price to the total
  void addTotalPrice(double productPrice) {
    _totalPrice += productPrice;
    _setPrefItem();
    notifyListeners();
  }

  // Remove product price from the total
  void removeTotalPrice(double productPrice) {
    _totalPrice -= productPrice;
    _setPrefItem();
    notifyListeners();
  }

  // Get the total price
  double getTotalPrice() {
    _getPrefItem();
    return _totalPrice;
  }

  // Increment item counter
  void addCounter() {
    _counter++;
    _setPrefItem();
    notifyListeners();
  }

  // Decrement item counter
  void removeCounter() {
    _counter--;
    _setPrefItem();
    notifyListeners();
  }

  // Get the current item counter
  int getCounter() {
    _getPrefItem();
    return _counter;
  }

  // Remove item from cart and update the total price and counter
  void removeItemFromCart(int productId, double productPrice) {
    db.deleteItem(productId).then((_) {
      removeTotalPrice(productPrice);
      removeCounter();

      // Recalculate total price after item removal
      _cart = db.getCartList();
      _cart.then((cartList) {
        if (cartList.isEmpty) {
          _totalPrice = 0;  // Reset subtotal if cart is empty
        } else {
          _totalPrice = 0;  // Recalculate total price for all remaining items
          for (var item in cartList) {
            _totalPrice += item.productPrice * item.quantity;
          }
        }
        _setPrefItem();  // Save the updated state
        notifyListeners();  // Update the UI
      });
    });
  }

  // Add item to cart and update the total price and counter
  Future<void> addItemToCart(Cart cartItem) async {
    await db.insert(cartItem).then((_) {
      addTotalPrice(cartItem.productPrice.toDouble() * cartItem.quantity);
      addCounter();
    });
  }

  // Update item quantity in the cart and recalculate the total price
  void updateItemQuantity(int productId, int newQuantity, double productPrice) {
    db.updateQuantity(productId, newQuantity).then((_) {
      // Recalculate the total price after quantity update
      _cart = db.getCartList();
      _cart.then((cartList) {
        _totalPrice = 0;  // Reset the total price
        for (var item in cartList) {
          _totalPrice += item.productPrice * item.quantity; // Multiply price by quantity
        }
        _setPrefItem(); // Store the updated values in shared preferences
        notifyListeners(); // Notify listeners to update the UI
      });
    });
  }
}
