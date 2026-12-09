import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutuku_e_commera/core/theme/app_colors.dart';
import 'package:kutuku_e_commera/features/home/presentation/widgets/product_card.dart';
import 'package:kutuku_e_commera/features/search/presentation/manager/bloc/search_bloc.dart';
import 'package:kutuku_e_commera/features/search/presentation/manager/bloc/search_event.dart';
import 'package:kutuku_e_commera/features/search/presentation/manager/bloc/search_state.dart';
import 'package:kutuku_e_commera/features/search/presentation/widgets/empty_search_widget.dart';
import 'package:kutuku_e_commera/features/search/presentation/widgets/filter_bottom_sheet.dart';

class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  final TextEditingController _searchController = TextEditingController();
  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: AppColors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: TextField(
          controller: _searchController,
          autofocus: true,
          onChanged: (value) {
            context.read<SearchBloc>().add(SearchQueryChangedEvent(value));
          },
          decoration: InputDecoration(
            hintText: 'Search products...',
            prefixIcon: const Icon(Icons.search, color: Colors.grey),
            hintStyle: TextStyle(color: AppColors.black),
            border: InputBorder.none,
            suffixIcon: IconButton(
              icon: const Icon(Icons.clear, color: Colors.grey, size: 20),
              onPressed: () {
                _searchController.clear();
                context.read<SearchBloc>().add(SearchQueryChangedEvent(''));
              },
            ),
            filled: true,
            fillColor: AppColors.headline,
            contentPadding: const EdgeInsets.symmetric(vertical: 0),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        actions: [
          BlocBuilder<SearchBloc, SearchState>(
            builder: ((context, state) {
              return IconButton(
                icon: Icon(Icons.tune_rounded, color: AppColors.primary),
                onPressed: () {
                  if (state is SearchLoadedState) {
                    final searchBloc = context.read<SearchBloc>();
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      builder: (_) => BlocProvider.value(
                        value: searchBloc,
                        child: FilterBottomSheet(currentState: state),
                      ),
                    );
                  }
                },
              );
            }),
          ),
        ],
      ),
      body: BlocBuilder<SearchBloc, SearchState>(
        builder: (context, state) {
          if (state is SearchLoadedState) {
            if (state.results.isEmpty) {
              return EmptySearchWidget(
                onReset: () => _searchController.clear(),
              );
            }
            return GridView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: state.results.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 20,
                childAspectRatio: 0.72,
              ),
              itemBuilder: (context, index) {
                return ProductCard(product: state.results[index]);
              },
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
