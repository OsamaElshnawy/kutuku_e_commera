import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutuku_e_commera/core/api/dio_client.dart';
import 'package:kutuku_e_commera/features/home/data/repos/home_repository.dart';
import 'package:kutuku_e_commera/features/home/presentation/manager/bloc/home_bloc.dart';
import 'package:kutuku_e_commera/features/home/presentation/manager/bloc/home_event.dart';
import 'package:kutuku_e_commera/features/home/presentation/manager/bloc/home_state.dart';
import 'package:kutuku_e_commera/features/home/presentation/widgets/custom_bottom_navigation_bar.dart';
import '../widgets/custom_home_app_bar.dart';
import '../widgets/custom_tab_bar.dart';
import '../widgets/home_tab_view.dart';
import '../widgets/category_tab_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          HomeBloc(HomeRepository(DioClient()))..add(FetchHomeDataEvent()),
      child: DefaultTabController(
        length: 2,
        child: Scaffold(
          bottomNavigationBar: const CustomBottomNavigationBar(),
          backgroundColor: Colors.white,
          appBar: const CustomHomeAppBar(),
          body: BlocBuilder<HomeBloc, HomeState>(
            builder: (context, state) {
              if (state is HomeLoadingState) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is HomeSuccessState) {
                return Column(
                  children: [
                    const CustomTabBar(),
                    Expanded(
                      child: TabBarView(
                        children: [
                          HomeTabView(products: state.products),
                          CategoryTabView(categories: state.categories),
                        ],
                      ),
                    ),
                  ],
                );
              } else if (state is HomeErrorState) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(state.message, textAlign: TextAlign.center),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: () =>
                            context.read<HomeBloc>().add(FetchHomeDataEvent()),
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                );
              }
              return const SizedBox();
            },
          ),
        ),
      ),
    );
  }
}
