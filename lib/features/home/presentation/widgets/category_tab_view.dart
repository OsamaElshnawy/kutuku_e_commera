import 'package:flutter/material.dart';
import 'category_card.dart';

class CategoryTabView extends StatelessWidget {
  final List<String> categories;
  final List<String> imagesUrls = const [
    "https://fakestoreapi.com/img/81Zt42ioCgL._AC_SX679_t.png",
    "https://fakestoreapi.com/img/71pWzhdJNwL._AC_UL640_QL65_ML3_t.png",
    "https://fakestoreapi.com/img/71-3HjGNDUL._AC_SY879._SX._UX._SY._UY_t.png",
    "https://fakestoreapi.com/img/81XH0e8fefL._AC_UY879_t.png",
  ];
  const CategoryTabView({super.key, required this.categories});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: categories.length,
      separatorBuilder: (context, index) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        return CategoryCard(
          imageUrl: imagesUrls[index % imagesUrls.length],
          categoryName: categories[index],
          index: index,
        );
      },
    );
  }
}
