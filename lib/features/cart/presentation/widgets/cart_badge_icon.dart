import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutuku_e_commera/core/theme/app_colors.dart';
import 'package:kutuku_e_commera/features/cart/presentation/manager/bloc/cart_bloc.dart';
import 'package:kutuku_e_commera/features/cart/presentation/manager/bloc/cart_state.dart';
import 'package:kutuku_e_commera/features/cart/presentation/views/cart_view.dart';

class CartBadgeIcon extends StatelessWidget {
  const CartBadgeIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartBloc, CartState>(
      builder: (context, state) {
        final count = state is CartUpdatedState ? state.totalItemCount : 0;
        return IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const CartView()),
            );
          },
          icon: Badge(
            isLabelVisible: count > 0,
            backgroundColor: AppColors.primary,
            label: Text(
              '$count',
              style: TextStyle(color: AppColors.headline, fontSize: 11),
            ),
            child: Icon(Icons.shopping_bag_outlined, color: AppColors.black),
          ),
        );
      },
    );
  }
}
