import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutuku_e_commera/core/theme/app_colors.dart';
import 'package:kutuku_e_commera/core/theme/app_text_styles.dart';
import 'package:kutuku_e_commera/features/cart/presentation/manager/bloc/cart_bloc.dart';
import 'package:kutuku_e_commera/features/cart/presentation/manager/bloc/cart_event.dart';
import 'package:kutuku_e_commera/features/home/data/models/product_model.dart';

class ProductBottomNavigationBar extends StatelessWidget {
  const ProductBottomNavigationBar({
    super.key,
    required this.product,
    required this.quantity,
  });
  final ProductModel product;
  final int quantity;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: const BoxDecoration(color: AppColors.background),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Price', style: AppTextStyles.headingMedium()),
              Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 3, right: 6),
                    child: Text(
                      '\$',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  Text(
                    (product.price * quantity).toStringAsFixed(2),
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ],
          ),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            onPressed: () {
              (context).read<CartBloc>().add(
                AddToCartEvent(product: product, quantity: quantity),
              );
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Added ${product.title} to cart!'),
                  backgroundColor: const Color(0xFF514EB7),
                  duration: const Duration(seconds: 2),
                ),
              );
            },
            label: const Text(
              'Add to Cart',
              style: TextStyle(
                color: AppColors.headline,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            icon: Icon(Icons.shopping_bag_outlined, color: AppColors.headline),
          ),
        ],
      ),
    );
  }
}
