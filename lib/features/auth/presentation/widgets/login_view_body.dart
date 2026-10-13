import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:kutuku_e_commera/core/theme/app_colors.dart';
import 'package:kutuku_e_commera/core/theme/app_text_styles.dart';
import 'package:kutuku_e_commera/features/auth/presentation/views/home_view.dart';
import 'package:kutuku_e_commera/features/auth/presentation/widgets/custom_head_line.dart';
import 'package:kutuku_e_commera/features/auth/presentation/widgets/custom_text_form_field.dart';
import 'package:kutuku_e_commera/features/auth/presentation/widgets/forget_password.dart';
import 'package:kutuku_e_commera/features/auth/presentation/widgets/google_sign_in_button.dart';
import 'package:kutuku_e_commera/features/onboarding/presentation/widgets/custom_button.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class LoginViewBody extends StatefulWidget {
  const LoginViewBody({super.key});

  @override
  State<LoginViewBody> createState() => _LoginViewBodyState();
}

class _LoginViewBodyState extends State<LoginViewBody> {
  bool obscureText = true;
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  bool isLoading = false;
  static final RegExp _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );
  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isLoading,

      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 32),
                CustomHeadLine(
                  headLine: 'Login Account',
                  style: AppTextStyles.headingLarge(),
                ),
                SizedBox(height: 8),
                CustomHeadLine(
                  headLine: 'Please login with registered account',
                  style: AppTextStyles.headingMedium(),
                ),
                SizedBox(height: 25),
                CustomHeadLine(
                  headLine: 'Email',
                  style: AppTextStyles.headingLarge(),
                ),
                SizedBox(height: 16),
                CustomTextFormField(
                  controller: _emailController,
                  prefixIcon: Icons.email,
                  hintText: 'Enter your email',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your email';
                    }
                    if (!_emailRegex.hasMatch(value)) {
                      return 'Please enter a valid email address';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 25),
                CustomHeadLine(
                  headLine: 'Password',
                  style: AppTextStyles.headingLarge(),
                ),
                SizedBox(height: 16),
                CustomTextFormField(
                  controller: _passwordController,
                  obscureText: obscureText,
                  prefixIcon: Icons.lock_outline,
                  suffixIcon: IconButton(
                    icon: Icon(
                      obscureText ? Icons.visibility : Icons.visibility_off,
                    ),
                    onPressed: () => setState(() => obscureText = !obscureText),
                  ),
                  hintText: 'Create your password',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your password';
                    }
                    if (value.length < 8) {
                      return 'Password must be at least 8 characters';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 25),
                CustomButton(
                  buttonColor: AppColors.primary,
                  buttonTitle: 'Login',
                  textStyle: AppTextStyles.buttonText(color: Colors.white),
                  onPressed: loginUser,
                ),
                SizedBox(height: 16),
                GestureDetector(
                  onTap: () {
                    showForgotPasswordSheet(
                      context,
                      onSendCode: (email) {
                        // Send the verification code to this email.
                      },
                    );
                  },
                  child: CustomHeadLine(
                    alignment: AlignmentGeometry.bottomRight,
                    headLine: 'Reset password',
                    style: AppTextStyles.headingSmall(),
                  ),
                ),
                SizedBox(height: 32),
                CustomHeadLine(
                  headLine: 'Or using other method',
                  style: AppTextStyles.headingMedium(),
                  alignment: Alignment.center,
                ),
                GoogleSignInButton(onPressed: signInWithGoogle),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> loginUser() async {
    setState(() => isLoading = true);

    UserCredential credential = await FirebaseAuth.instance
        .signInWithEmailAndPassword(
          email: _emailController.text,
          password: _passwordController.text,
        );
    if (credential.user != null) {
      // Navigate to the home screen.
    } else {
      showErrorSnackBar('Failed to login. Please try again.');
    }

    setState(() => isLoading = false);
    Navigator.pop(context);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const HomeView()),
    );
  }

  void showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  Future<void> signInWithGoogle() async {
    try {
      if (kIsWeb) {
        GoogleAuthProvider authProvider = GoogleAuthProvider();
        await FirebaseAuth.instance.signInWithPopup(authProvider);
      } else {
        final GoogleSignIn googleSignIn = GoogleSignIn.instance;
        if (defaultTargetPlatform == TargetPlatform.android) {
          await googleSignIn.initialize();
        }
        final GoogleSignInAccount googleUser = await googleSignIn
            .authenticate();

        final GoogleSignInAuthentication googleAuth = googleUser.authentication;
        final AuthCredential credential = GoogleAuthProvider.credential(
          idToken: googleAuth.idToken,
        );
        await FirebaseAuth.instance.signInWithCredential(credential);
      }
    } catch (_) {
      if (mounted) {
        showErrorSnackBar(' Unexpected Error while signin with Google');
      }
    }
  }
}
