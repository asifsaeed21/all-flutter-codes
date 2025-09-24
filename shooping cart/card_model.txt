class Cart {
  final int id;
  final String productID;
  final String productName;
  final int productPrice;
  int quantity;  // Allow this to be mutable
  final String unitTag;
  final String image;
  final int initialPrice;

  Cart({
    required this.id,
    required this.productID,
    required this.productName,
    required this.productPrice,
    required this.quantity,
    required this.unitTag,
    required this.image,
    required this.initialPrice,
  });

  // Factory constructor to create a Cart object from a map (for database reading)
  factory Cart.fromMap(Map<String, dynamic> map) {
    return Cart(
      id: map['id'],
      productID: map['productId'],
      productName: map['productName'],
      productPrice: map['productPrice'],
      quantity: map['quantity'],
      unitTag: map['unitTag'],
      image: map['image'],
      initialPrice: map['initialPrice'],
    );
  }

  // Convert the Cart object into a map (for database writing)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'productId': productID,
      'productName': productName,
      'productPrice': productPrice,
      'quantity': quantity,
      'unitTag': unitTag,
      'image': image,
      'initialPrice': initialPrice,
    };
  }

  // Method to get the total price for this item based on its quantity
  double get totalPrice => productPrice * quantity.toDouble();

  // Method to update the quantity of an item
  void updateQuantity(int newQuantity) {
    quantity = newQuantity;
  }
}
