import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutuku_e_commera/core/theme/app_theme.dart';
import 'package:kutuku_e_commera/features/auth/presentation/views/wrapper.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:kutuku_e_commera/features/cart/presentation/manager/bloc/cart_bloc.dart';
import 'package:kutuku_e_commera/features/favorites/presentation/manager/bloc/favorites_bloc.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const Kutuku());
}

class Kutuku extends StatelessWidget {
  const Kutuku({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => CartBloc()),
        BlocProvider(create: (context) => FavoritesBloc()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Kutuku',
        theme: AppTheme.lightTheme,
        home: const Wrapper(),
      ),
    );
  }
}
