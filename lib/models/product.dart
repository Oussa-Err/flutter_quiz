/// Simple Product model for ISMAGI Shop
/// Used to represent a product in the e-commerce app
class Product {
  final String id;
  final String name;
  final double price;
  final String description;
  final String imageUrl;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.description,
    required this.imageUrl,
  });
}
