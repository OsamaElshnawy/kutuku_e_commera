import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutuku_e_commera/core/theme/app_colors.dart';
import 'package:kutuku_e_commera/features/cart/presentation/manager/bloc/cart_bloc.dart';
import 'package:kutuku_e_commera/features/cart/presentation/manager/bloc/cart_state.dart';
import 'package:kutuku_e_commera/features/cart/presentation/widgets/cart_item_card.dart';
import 'package:kutuku_e_commera/features/cart/presentation/widgets/cart_summary_section.dart';
import 'package:kutuku_e_commera/features/cart/presentation/widgets/empty_cart_widget.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        centerTitle: true,
        elevation: 0,
        title: Text(
          'My Cart',
          style: TextStyle(color: AppColors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: BlocBuilder<CartBloc, CartState>(
        builder: (context, state) {
          if (state is CartUpdatedState && state.items.isNotEmpty) {
            return Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(20),
                    itemCount: state.items.length,
                    itemBuilder: (context, index) {
                      return CartItemCard(item: state.items[index]);
                    },
                  ),
                ),
                CartSummarySection(state: state),
              ],
            );
          }
          return const EmptyCartWidget();
        },
      ),
    );
  }
}
