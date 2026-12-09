import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutuku_e_commera/core/theme/app_colors.dart';
import 'package:kutuku_e_commera/features/cart/presentation/manager/bloc/cart_bloc.dart';
import 'package:kutuku_e_commera/features/cart/presentation/manager/bloc/cart_state.dart';
import 'package:kutuku_e_commera/features/cart/presentation/views/cart_view.dart';
import 'package:kutuku_e_commera/features/favorites/presentation/views/favorites_view.dart';

class CustomBottomNavigationBar extends StatelessWidget {
  const CustomBottomNavigationBar({super.key});
  final int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      onTap: (index) {
        if (index == 1) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const CartView()),
          );
        } else if (index == 2) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const FavoritesView()),
          );
        }
      },
      enableFeedback: true,
      currentIndex: selectedIndex,
      type: BottomNavigationBarType.fixed,
      unselectedItemColor: AppColors.lightPurble,
      selectedItemColor: AppColors.primary,
      items: <BottomNavigationBarItem>[
        BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'Home'),
        BottomNavigationBarItem(
          icon: BlocBuilder<CartBloc, CartState>(
            builder: (context, state) {
              final count = state is CartUpdatedState
                  ? state.totalItemCount
                  : 0;
              return Badge(
                isLabelVisible: count > 0,
                label: Text(
                  '$count',
                  style: const TextStyle(
                    color: AppColors.headline,
                    fontSize: 11,
                  ),
                ),
                child: Icon(Icons.shopping_bag_outlined),
              );
            },
          ),
          label: 'Cart',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.favorite_border),
          label: 'Favorite',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          label: 'My Profile',
        ),
      ],
    );
  }
}
