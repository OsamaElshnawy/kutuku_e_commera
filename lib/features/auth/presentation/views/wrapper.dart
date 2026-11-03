import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:kutuku_e_commera/features/auth/presentation/views/login_view.dart';
import 'package:kutuku_e_commera/features/home/presentation/views/home_view.dart';
import 'package:kutuku_e_commera/features/onboarding/presentation/views/onboarding_view.dart';

class Wrapper extends StatelessWidget {
  const Wrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return SnackBar(content: Text('${snapshot.error}'));
          } else {
            if (snapshot.data == null) {
              return const OnboardingView();
            } else {
              return const HomeView();
            }
          }
        },
      ),
    );
  }
}
