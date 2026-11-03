import 'package:flutter/material.dart';
import 'package:kutuku_e_commera/core/theme/app_theme.dart';
import 'package:kutuku_e_commera/features/auth/presentation/views/wrapper.dart';
import 'package:kutuku_e_commera/features/onboarding/presentation/views/onboarding_view.dart';
import 'package:firebase_core/firebase_core.dart';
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
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kutuku',
      theme: AppTheme.lightTheme,
      home: const Wrapper(),
    );
  }
}
