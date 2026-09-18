import 'package:flutter/material.dart';
import 'package:kutuku_e_commera/features/auth/presentation/widgets/register_view_body.dart';

class RegisterView extends StatelessWidget {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: SafeArea(child: RegisterViewBody()));
  }
}
