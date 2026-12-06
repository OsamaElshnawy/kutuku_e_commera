import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutuku_e_commera/core/theme/app_colors.dart';
import 'package:kutuku_e_commera/features/favorites/presentation/manager/bloc/favorites_bloc.dart';
import 'package:kutuku_e_commera/features/favorites/presentation/manager/bloc/favorites_state.dart';
import 'package:kutuku_e_commera/features/favorites/presentation/widgets/empty_favorites_widget.dart';
import 'package:kutuku_e_commera/features/favorites/presentation/widgets/favorite_item_card.dart';

class FavoritesView extends StatelessWidget {
  const FavoritesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text(
          "Favorites",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<FavoritesBloc, FavoritesState>(
        builder: (context, state) {
          if (state is FavoriteUpdatedState && state.favorites.isNotEmpty) {
            return GridView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: state.favorites.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 20,
                mainAxisExtent: 265,
              ),
              itemBuilder: (context, index) {
                return FavoriteItemCard(product: state.favorites[index]);
              },
            );
          }
          return const EmptyFavoritesWidget();
        },
      ),
    );
  }
}
