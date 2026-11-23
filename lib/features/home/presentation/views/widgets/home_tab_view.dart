import 'package:flutter/material.dart';
import 'package:kutuku_e_commera/core/theme/app_colors.dart';
import 'package:kutuku_e_commera/features/home/data/models/product_model.dart';
import 'package:kutuku_e_commera/features/home/presentation/views/widgets/product_card.dart';
import 'offer_banner.dart';

class HomeTabView extends StatelessWidget {
  final List<ProductModel> products;

  const HomeTabView({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const OfferBanner(),
          const SizedBox(height: 20),
          // عنوان قسم المنتجات
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(
                children: [
                  Text(
                    'Popular Products',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.navyBlue,
                    ),
                  ),
                  SizedBox(width: 4),
                  Text('🔥', style: TextStyle(fontSize: 16)),
                ],
              ),
              TextButton(onPressed: () {}, child: const Text('See All')),
            ],
          ),
          const SizedBox(height: 12),

          // شبكة المنتجات
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: products.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 16,
              childAspectRatio: 0.68,
            ),
            itemBuilder: (context, index) {
              // سنعيد هنا كارت المنتج
              return ProductCard(product: products[index]);
            },
          ),
        ],
      ),
    );
  }
}
