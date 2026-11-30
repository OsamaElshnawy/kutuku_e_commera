import 'package:flutter/material.dart';
import 'package:kutuku_e_commera/core/theme/app_colors.dart';
import 'package:kutuku_e_commera/features/cart/presentation/widgets/cart_badge_icon.dart';
import 'package:kutuku_e_commera/features/home/data/models/product_model.dart';
import 'package:kutuku_e_commera/features/product_details/presentation/widgets/product_bottom_navigation_bar.dart';
import 'package:kutuku_e_commera/features/product_details/presentation/widgets/product_image_slider.dart';
import 'package:kutuku_e_commera/features/product_details/presentation/widgets/product_info_section.dart';

class ProductDetailsView extends StatefulWidget {
  const ProductDetailsView({super.key, required this.product});
  final ProductModel product;

  @override
  State<ProductDetailsView> createState() => _ProductDetailsViewState();
}

class _ProductDetailsViewState extends State<ProductDetailsView> {
  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        elevation: 0,
        title: Text(
          'Detail Product',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        actions: [CartBadgeIcon()],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 40),
            ProductImageSlider(imageUrl: widget.product.image),
            SizedBox(height: 16),
            ProductInfoSection(
              productModel: widget.product,
              quantity: quantity,
              onQuantityChanged: (newQuantity) {
                setState(() {
                  quantity = newQuantity;
                });
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: ProductBottomNavigationBar(
        product: widget.product,
        quantity: quantity,
      ),
    );
  }
}
