  import 'package:flutter/material.dart';
  import 'package:flutter_bloc/flutter_bloc.dart';
  import 'package:kutuku_e_commera/core/theme/app_colors.dart';
  import 'package:kutuku_e_commera/features/home/presentation/manager/bloc/home_bloc.dart';
  import 'package:kutuku_e_commera/features/home/presentation/manager/bloc/home_state.dart';
  import 'package:kutuku_e_commera/features/search/presentation/manager/bloc/search_bloc.dart';
  import 'package:kutuku_e_commera/features/search/presentation/views/search_view.dart';

  class CustomHomeAppBar extends StatelessWidget implements PreferredSizeWidget {
    const CustomHomeAppBar({super.key});

    @override
    Widget build(BuildContext context) {
      return AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.background,
        elevation: 0,
        title: Row(
          children: [
            const CircleAvatar(
              radius: 20,
              backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=11'),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Hi, Jonathan',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                Text(
                  "Let's go shopping",
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              final homeState = context.read<HomeBloc>().state;
              if (homeState is HomeSuccessState) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => BlocProvider(
                      create: (_) => SearchBloc(allProducts: homeState.products),
                      child: const SearchView(),
                    ),
                  ),
                );
              }
            },
            icon: const Icon(Icons.search, color: Colors.black),
          ),
          Stack(
            children: [
              IconButton(
                onPressed: () {},
                icon: const Icon(
                  Icons.notifications_outlined,
                  color: Colors.black,
                ),
              ),
              Positioned(
                right: 10,
                top: 10,
                child: Container(
                  width: 9,
                  height: 9,
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ],
      );
    }

    @override
    Size get preferredSize => const Size.fromHeight(kToolbarHeight);
  }
