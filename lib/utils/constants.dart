import 'package:flutter/material.dart';

class AppColors {
  // ألوان الخلفية
  static const List<Color> backgroundGradient = [
    Color(0xFF667eea),
    Color(0xFF764ba2),
    Color(0xFFf093fb),
    Color(0xFFf5576c),
  ];

           // ألوان الزجاج
         static const Color glassBorder = Colors.white;
         static const double glassOpacity = 0.2;
         static const double glassBlur = 10.0;
         static const Color glassBackground = Colors.white10;

  // ألوان النصوص
  static const Color primaryText = Colors.white;
  static const Color secondaryText = Colors.white70;
  static const Color errorText = Color(0xFFFF6B6B);

  // ألوان الأزرار
  static const List<Color> buttonGradient = [
    Color(0xFF667eea),
    Color(0xFF764ba2),
  ];

  // ألوان الحقول
  static const Color fieldBorder = Colors.white24;
  static const Color fieldBackground = Colors.white10;
}

class AppSizes {
  // أحجام النصوص
  static const double titleSize = 32.0;
  static const double subtitleSize = 16.0;
  static const double bodySize = 14.0;

  // أحجام المسافات
  static const double paddingSmall = 10.0;
  static const double paddingMedium = 20.0;
  static const double paddingLarge = 30.0;
  static const double paddingExtraLarge = 60.0;

  // أحجام الحقول
  static const double fieldHeight = 55.0;
  static const double buttonHeight = 55.0;
  static const double borderRadius = 15.0;

  // أحجام الأيقونات
  static const double iconSize = 80.0;
  static const double smallIconSize = 20.0;
}

class AppStrings {
  // نصوص تسجيل الدخول
  static const String welcomeTitle = 'مرحباً بك';
  static const String welcomeSubtitle = 'سجل دخولك للوصول إلى حسابك';
  static const String emailLabel = 'البريد الإلكتروني';
  static const String passwordLabel = 'كلمة المرور';
  static const String loginButton = 'تسجيل الدخول';
  static const String forgotPassword = 'نسيت كلمة المرور؟';
  static const String createAccount = 'إنشاء حساب';
  static const String socialLoginText = 'أو سجل دخولك باستخدام';
  static const String googleLabel = 'Google';
  static const String facebookLabel = 'Facebook';
  static const String loginSuccess = 'تم تسجيل الدخول بنجاح!';

  // رسائل التحقق
  static const String emailRequired = 'يرجى إدخال البريد الإلكتروني';
  static const String emailInvalid = 'يرجى إدخال بريد إلكتروني صحيح';
  static const String passwordRequired = 'يرجى إدخال كلمة المرور';
  static const String passwordTooShort = 'كلمة المرور يجب أن تكون 6 أحرف على الأقل';
}

class AppAnimations {
  // مدة الحركات
  static const Duration fadeDuration = Duration(milliseconds: 1500);
  static const Duration slideDuration = Duration(milliseconds: 1200);
  static const Duration backgroundDuration1 = Duration(seconds: 20);
  static const Duration backgroundDuration2 = Duration(seconds: 15);
  static const Duration backgroundDuration3 = Duration(seconds: 25);
}