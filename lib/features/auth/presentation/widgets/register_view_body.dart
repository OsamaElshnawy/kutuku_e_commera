import 'dart:math';
import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:kutuku_e_commera/features/auth/presentation/views/home_view.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:kutuku_e_commera/core/theme/app_colors.dart';
import 'package:kutuku_e_commera/core/theme/app_text_styles.dart';
import 'package:kutuku_e_commera/features/auth/presentation/widgets/custom_head_line.dart';
import 'package:kutuku_e_commera/features/auth/presentation/widgets/custom_text_form_field.dart';
import 'package:kutuku_e_commera/features/auth/presentation/widgets/google_sign_in_button.dart';
import 'package:kutuku_e_commera/features/auth/presentation/widgets/register_header.dart';
import 'package:kutuku_e_commera/features/auth/presentation/widgets/success_bottom_sheet.dart';
import 'package:kutuku_e_commera/features/auth/presentation/widgets/verification_view_body.dart';
import 'package:kutuku_e_commera/features/onboarding/presentation/widgets/custom_button.dart';

class RegisterViewBody extends StatefulWidget {
  const RegisterViewBody({super.key});

  @override
  State<RegisterViewBody> createState() => _RegisterViewBodyState();
}

class _RegisterViewBodyState extends State<RegisterViewBody> {
  bool obscureText = true;
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  bool isLoading = false;

  static final RegExp _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  String _generateVerificationCode() {
    final random = Random();
    return (random.nextInt(9000) + 1000).toString();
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
                const RegisterHeader(),
                const SizedBox(height: 25),
                // Username
                CustomHeadLine(
                  headLine: 'Username',
                  style: AppTextStyles.headingLarge(),
                ),
                const SizedBox(height: 16),
                CustomTextFormField(
                  controller: _usernameController,
                  prefixIcon: Icons.person,
                  hintText: 'Create your username',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your username';
                    }
                    if (value.length < 3) {
                      return 'Username must be at least 3 characters';
                    }
                    return null;
                  },
                ),

                // Email
                const SizedBox(height: 25),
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
                    if (!_emailRegex.hasMatch(value)) {
                      return 'Please enter a valid email address';
                    }
                    return null;
                  },
                ),

                // Password
                const SizedBox(height: 25),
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

                // Create Account Button
                const SizedBox(height: 25),
                CustomButton(
                  buttonColor: AppColors.primary,
                  buttonTitle: 'Create Account',
                  textStyle: AppTextStyles.buttonText(color: Colors.white),
                  onPressed: _onRegisterPressed,
                ),

                // Divider Section
                const SizedBox(height: 32),
                CustomHeadLine(
                  headLine: 'Or using other method',
                  style: AppTextStyles.headingMedium(),
                  alignment: Alignment.center,
                ),
                const SizedBox(height: 32),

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

  void _onRegisterPressed() async {
    if (!formKey.currentState!.validate()) return;

    FocusScope.of(context).unfocus();
    setState(() => isLoading = true);

    // 1. توليد الرمز العشوائي (4 أرقام)
    String currentCode = _generateVerificationCode();

    // 2. إرسال البريد الإلكتروني عبر Dio
    bool isSent = await sendEmailOTP(
      userEmail: _emailController.text.trim(),
      otpCode: currentCode,
    );

    setState(() => isLoading = false);

    if (!isSent && mounted) {
      _showErrorSnackBar('فشل إرسال رمز التحقق، تأكد من البريد الإلكتروني');
      return;
    }

    if (!mounted) return;

    // 3. الانتقال لشاشة VerificationView بعد النجاح
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) {
          return VerificationView(
            email: _emailController.text.trim(),
            onSubmit: (enteredCode) async {
              if (enteredCode == currentCode) {
                await registerUser();
                if (mounted) _showSuccessBottomSheet();
              } else {
                _showErrorSnackBar('رمز التحقق غير صحيح، حاول مرة أخرى');
              }
            },
            onResend: () async {
              // إعادة توليد وإرسال رمز جديد بـ Dio عند الضغط على Resend
              currentCode = _generateVerificationCode();
              await sendEmailOTP(
                userEmail: _emailController.text.trim(),
                otpCode: currentCode,
              );
            },
          );
        },
      ),
    );
  }

  void _showSuccessBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: false,
      enableDrag: false,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      builder: (sheetContext) {
        return SuccessBottomSheet(
          // Navigate to HomeView

          onGoToHome: () {
            Navigator.pop(sheetContext);
            Navigator.pop(context);
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const HomeView()),
            );
          },
        );
      },
    );
  }

  Future<void> registerUser() async {
    setState(() => isLoading = true);

    try {
      UserCredential userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: _emailController.text.trim(),
            password: _passwordController.text,
          );

      await userCredential.user?.updateDisplayName(
        _usernameController.text.trim(),
      );
      await userCredential.user?.reload();
    } on FirebaseAuthException catch (e) {
      if (mounted) handleAuthError(e);
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  void handleAuthError(FirebaseAuthException e) {
    String errorMessage = 'حدث خطأ أثناء التسجيل';
    if (e.code == 'weak-password') {
      errorMessage = 'كلمة المرور ضعيفة جداً';
    } else if (e.code == 'email-already-in-use') {
      errorMessage = 'هذا البريد الإلكتروني مستخدم بالفعل';
    } else if (e.code == 'invalid-email') {
      errorMessage = 'البريد الإلكتروني غير صالح';
    }
    _showErrorSnackBar(errorMessage);
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  Future<bool> sendEmailOTP({
    required String userEmail,
    required String otpCode,
  }) async {
    print('📧 Sending to: $userEmail'); // ✅ للتأكد
    print('🔑 OTP: $otpCode');
    final dio = Dio();

    const serviceId = 'service_7a1ou8s'; // من حساب EmailJS
    const templateId = 'template_zmji231'; // من حساب EmailJS
    const userId = 'wFw-LFdaW7xozmiec'; // من حساب EmailJS

    const url = 'https://api.emailjs.com/api/v1.0/email/send';

    try {
      final response = await dio.post(
        url,
        data: {
          'service_id': serviceId,
          'template_id': templateId,
          'user_id': userId,
          'template_params': {'user_email': userEmail, 'otp_code': otpCode},
        },
        options: Options(headers: {'Content-Type': 'application/json'}),
      );

      if (kDebugMode) {
        print('✅ Email sent successfully: ${response.statusCode}');
      }
      return response.statusCode == 200;
    } on DioException catch (e) {
      if (kDebugMode) {
        print('❌ Dio Error: ${e.response?.statusCode} - ${e.response?.data}');
      }
      return false;
    } catch (e) {
      if (kDebugMode) {
        print('❌ Unexpected Error: $e');
      }
      return false;
    }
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
        _showErrorSnackBar(' Unexpected Error while signin with Google');
      }
    }
  }
}
