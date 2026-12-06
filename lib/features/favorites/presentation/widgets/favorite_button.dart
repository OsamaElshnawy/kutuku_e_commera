import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutuku_e_commera/features/favorites/presentation/manager/bloc/favorites_bloc.dart';
import 'package:kutuku_e_commera/features/favorites/presentation/manager/bloc/favorites_event.dart';
import 'package:kutuku_e_commera/features/favorites/presentation/manager/bloc/favorites_state.dart';
import 'package:kutuku_e_commera/features/home/data/models/product_model.dart';

class FavoriteButton extends StatelessWidget {
  final ProductModel product;
  final double size;
  const FavoriteButton({super.key, required this.product, this.size = 24});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoritesBloc, FavoritesState>(
      builder: (context, state) {
        final isFav =
            state is FavoriteUpdatedState && state.isFavorite(product.id);
        return GestureDetector(
          onTap: () {
            context.read<FavoritesBloc>().add(ToggleFavoriteEvent(product));
          },
          child: Icon(
            isFav ? Icons.favorite : Icons.favorite_border,
            color: isFav ? Colors.red : Colors.grey,
            size: size,
          ),
        );
      },
    );
  }
}
