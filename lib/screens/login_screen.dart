import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../widgets/glass_container.dart';
import '../widgets/animated_background.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';
import '../utils/constants.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isPasswordVisible = false;
  bool _isLoading = false;

  late AnimationController _fadeController;
  late AnimationController _slideController;

  @override
  void initState() {
    super.initState();
             _fadeController = AnimationController(
           duration: AppAnimations.fadeDuration,
           vsync: this,
         );
         _slideController = AnimationController(
           duration: AppAnimations.slideDuration,
           vsync: this,
         );

    _fadeController.forward();
    _slideController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      // محاكاة عملية تسجيل الدخول
      await Future.delayed(const Duration(seconds: 2));

      setState(() {
        _isLoading = false;
      });

                   if (mounted) {
               ScaffoldMessenger.of(context).showSnackBar(
                 SnackBar(
                   content: Text(AppStrings.loginSuccess),
                   backgroundColor: Colors.green.withOpacity(0.8),
                   behavior: SnackBarBehavior.floating,
                   shape: RoundedRectangleBorder(
                     borderRadius: BorderRadius.circular(10),
                   ),
                 ),
               );
             }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // الخلفية المتحركة
          const AnimatedBackground(),
          
          // المحتوى الرئيسي
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const SizedBox(height: 60),
                  
                                           // العنوان المتحرك
                         FadeTransition(
                           opacity: _fadeController,
                           child: Column(
                             children: [
                               Icon(
                                 Icons.lock_outline,
                                 size: AppSizes.iconSize,
                                 color: AppColors.primaryText.withOpacity(0.9),
                               ),
                               const SizedBox(height: AppSizes.paddingMedium),
                               Text(
                                 AppStrings.welcomeTitle,
                                 style: TextStyle(
                                   fontSize: AppSizes.titleSize,
                                   fontWeight: FontWeight.bold,
                                   color: AppColors.primaryText,
                                   shadows: [
                                     Shadow(
                                       color: Colors.black.withOpacity(0.3),
                                       offset: const Offset(2, 2),
                                       blurRadius: 4,
                                     ),
                                   ],
                                 ),
                               ),
                               const SizedBox(height: AppSizes.paddingSmall),
                               Text(
                                 AppStrings.welcomeSubtitle,
                                 style: TextStyle(
                                   fontSize: AppSizes.subtitleSize,
                                   color: AppColors.secondaryText,
                                 ),
                               ),
                             ],
                           ),
                         ),
                  
                  const SizedBox(height: 60),
                  
                  // نموذج تسجيل الدخول
                  SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0, 0.5),
                      end: Offset.zero,
                    ).animate(CurvedAnimation(
                      parent: _slideController,
                      curve: Curves.easeOutCubic,
                    )),
                    child: GlassContainer(
                      child: Padding(
                        padding: const EdgeInsets.all(30),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                                                                   // حقل البريد الإلكتروني
                                     EmailTextField(
                                       controller: _emailController,
                                     ),

                                     const SizedBox(height: AppSizes.paddingMedium),

                                     // حقل كلمة المرور
                                     PasswordTextField(
                                       controller: _passwordController,
                                     ),

                                     const SizedBox(height: AppSizes.paddingLarge),

                                     // زر تسجيل الدخول
                                     AnimatedButton(
                                       text: AppStrings.loginButton,
                                       onPressed: _handleLogin,
                                       isLoading: _isLoading,
                                     ),
                              
                              const SizedBox(height: 20),
                              
                                                                   const SizedBox(height: AppSizes.paddingMedium),

                                     // روابط إضافية
                                     Row(
                                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                       children: [
                                         TextButton(
                                           onPressed: () {
                                             // إعادة تعيين كلمة المرور
                                           },
                                           child: Text(
                                             AppStrings.forgotPassword,
                                             style: TextStyle(
                                               color: AppColors.secondaryText,
                                               fontSize: AppSizes.bodySize,
                                             ),
                                           ),
                                         ),
                                         TextButton(
                                           onPressed: () {
                                             // إنشاء حساب جديد
                                           },
                                           child: Text(
                                             AppStrings.createAccount,
                                             style: TextStyle(
                                               color: AppColors.secondaryText,
                                               fontSize: AppSizes.bodySize,
                                             ),
                                           ),
                                         ),
                                       ],
                                     ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 40),
                  
                                           // أزرار تسجيل الدخول الاجتماعي
                         FadeTransition(
                           opacity: _fadeController,
                           child: Column(
                             children: [
                               Text(
                                 AppStrings.socialLoginText,
                                 style: TextStyle(
                                   color: AppColors.secondaryText,
                                   fontSize: AppSizes.bodySize,
                                 ),
                               ),
                               const SizedBox(height: AppSizes.paddingMedium),
                               Row(
                                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                 children: [
                                   SocialButton(
                                     icon: Icons.g_mobiledata,
                                     label: AppStrings.googleLabel,
                                     onPressed: () {},
                                   ),
                                   SocialButton(
                                     icon: Icons.facebook,
                                     label: AppStrings.facebookLabel,
                                     onPressed: () {},
                                   ),
                                 ],
                               ),
                             ],
                           ),
                         ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  
}