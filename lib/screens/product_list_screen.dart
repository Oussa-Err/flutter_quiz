import 'package:flutter/material.dart';
import '../models/product.dart';
import 'product_detail_screen.dart';

/// Product List Screen - Displays all products with enhanced visuals
/// Uses mock data for demonstration with actual image URLs
class ProductListScreen extends StatelessWidget {
  ProductListScreen({super.key});

  // Mock data for products with real image URLs
  final List<Product> _products = [
    Product(
      id: '1',
      name: 'Laptop',
      price: 999.99,
      description: 'High-performance laptop for work and gaming. Fast processor, 16GB RAM, 512GB SSD.',
      imageUrl: 'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?w=400',
    ),
    Product(
      id: '2',
      name: 'Smartphone',
      price: 699.99,
      description: 'Latest smartphone with advanced camera and long-lasting battery life.',
      imageUrl: 'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=400',
    ),
    Product(
      id: '3',
      name: 'Headphones',
      price: 149.99,
      description: 'Premium wireless headphones with noise cancellation.',
      imageUrl: 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=400',
    ),
    Product(
      id: '4',
      name: 'Smartwatch',
      price: 249.99,
      description: 'Fitness tracker with heart rate monitor and notifications.',
      imageUrl: 'https://images.unsplash.com/photo-1508685096489-7aacd43bd3b1?w=400',
    ),
    Product(
      id: '5',
      name: 'Backpack',
      price: 49.99,
      description: 'Durable backpack with multiple compartments for school or travel.',
      imageUrl: 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=400',
    ),
    Product(
      id: '6',
      name: 'Notebook',
      price: 12.99,
      description: 'High-quality notebook for taking notes and sketches.',
      imageUrl: 'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?w=400',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text('Products'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _products.length,
        itemBuilder: (context, index) {
          final product = _products[index];
          return Card(
            elevation: 4,
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProductDetailScreen(product: product),
                  ),
                );
              },
              borderRadius: BorderRadius.circular(16),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    // Product image
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        product.imageUrl,
                        width: 80,
                        height: 80,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: 80,
                            height: 80,
                            color: Colors.grey[300],
                            child: Icon(
                              _getIconForProduct(product.name),
                              size: 40,
                              color: Colors.grey[600],
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(width: 16),
                    // Product info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            product.name,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '\$${product.price.toStringAsFixed(2)}',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.green[700],
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Arrow icon
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                      color: Colors.grey[400],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // Helper method to get icons based on product name
  IconData _getIconForProduct(String name) {
    switch (name.toLowerCase()) {
      case 'laptop':
        return Icons.laptop;
      case 'smartphone':
        return Icons.smartphone;
      case 'headphones':
        return Icons.headphones;
      case 'smartwatch':
        return Icons.watch;
      case 'backpack':
        return Icons.backpack;
      case 'notebook':
        return Icons.book;
      default:
        return Icons.shopping_cart;
    }
  }
}
