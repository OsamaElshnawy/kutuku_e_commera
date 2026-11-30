import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:kutuku_e_commera/features/home/presentation/views/home_view.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

import 'package:kutuku_e_commera/core/theme/app_colors.dart';
import 'package:kutuku_e_commera/core/theme/app_text_styles.dart';
import 'package:kutuku_e_commera/features/auth/presentation/widgets/custom_head_line.dart';
import 'package:kutuku_e_commera/features/auth/presentation/widgets/custom_text_form_field.dart';
import 'package:kutuku_e_commera/features/auth/presentation/widgets/forget_password.dart';
import 'package:kutuku_e_commera/features/auth/presentation/widgets/google_sign_in_button.dart';
import 'package:kutuku_e_commera/features/onboarding/presentation/widgets/custom_button.dart';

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
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 32),
                CustomHeadLine(
                  headLine: 'Login Account',
                  style: AppTextStyles.headingLarge(),
                ),
                const SizedBox(height: 8),
                CustomHeadLine(
                  headLine: 'Please login with registered account',
                  style: AppTextStyles.headingMedium(),
                ),
                const SizedBox(height: 25),

                // Email
                CustomHeadLine(
                  headLine: 'Email',
                  style: AppTextStyles.headingLarge(),
                ),
                const SizedBox(height: 16),
                CustomTextFormField(
                  controller: _emailController,
                  prefixIcon: Icons.email,
                  hintText: 'Enter your email',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your email';
                    }
                    if (!_emailRegex.hasMatch(value.trim())) {
                      return 'Please enter a valid email address';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 25),

                // Password
                CustomHeadLine(
                  headLine: 'Password',
                  style: AppTextStyles.headingLarge(),
                ),
                const SizedBox(height: 16),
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
                  hintText: 'Enter your password',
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
                const SizedBox(height: 12),

                // Reset Password Link
                GestureDetector(
                  onTap: _onResetPasswordPressed,
                  child: CustomHeadLine(
                    alignment: Alignment.centerRight,
                    headLine: 'Reset password',
                    style: AppTextStyles.headingSmall(),
                  ),
                ),
                const SizedBox(height: 25),

                // Login Button
                CustomButton(
                  buttonColor: AppColors.primary,
                  buttonTitle: 'Login',
                  textStyle: AppTextStyles.buttonText(color: Colors.white),
                  onPressed: loginUser,
                ),
                const SizedBox(height: 32),

                // Divider Section
                CustomHeadLine(
                  headLine: 'Or using other method',
                  style: AppTextStyles.headingMedium(),
                  alignment: Alignment.center,
                ),
                const SizedBox(height: 24),

                // Google Sign In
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
    if (!formKey.currentState!.validate()) return;

    FocusScope.of(context).unfocus();
    setState(() => isLoading = true);

    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );

      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomeView()),
        );
      }
    } on FirebaseAuthException catch (e) {
      if (mounted) _handleAuthError(e);
    } catch (_) {
      if (mounted) showErrorSnackBar('حدث خطأ غير متوقع، حاول لاحقاً');
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  void _onResetPasswordPressed() {
    showForgotPasswordSheet(
      context,
      onSendCode: (email) async {
        Navigator.pop(context); // إغلاق الـ BottomSheet
        try {
          await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(
                  'تم إرسال رابط إعادة تعيين كلمة المرور إلى بريدك',
                ),
                backgroundColor: Colors.green,
              ),
            );
          }
        } catch (_) {
          if (mounted) {
            showErrorSnackBar('فشل إرسال البريد، تأكد من صحة العنوان');
          }
        }
      },
    );
  }

  void _handleAuthError(FirebaseAuthException e) {
    String errorMessage = 'فشل تسجيل الدخول، تأكد من البيانات';
    if (e.code == 'user-not-found') {
      errorMessage = 'هذا الحساب غير موجود';
    } else if (e.code == 'wrong-password' || e.code == 'invalid-credential') {
      errorMessage = 'كلمة المرور أو البريد الإلكتروني غير صحيح';
    } else if (e.code == 'invalid-email') {
      errorMessage = 'البريد الإلكتروني غير صالح';
    }
    showErrorSnackBar(errorMessage);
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
        // ignore: unnecessary_nullable_for_final_variable_declarations
        final GoogleSignInAccount? googleUser = await googleSignIn
            .authenticate();
        if (googleUser == null) return;

        final GoogleSignInAuthentication googleAuth = googleUser.authentication;
        final AuthCredential credential = GoogleAuthProvider.credential(
          idToken: googleAuth.idToken,
        );
        await FirebaseAuth.instance.signInWithCredential(credential);
      }

      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomeView()),
        );
      }
    } catch (_) {
      if (mounted) {
        showErrorSnackBar('حدث خطأ أثناء تسجيل الدخول بـ Google');
      }
    }
  }
}
