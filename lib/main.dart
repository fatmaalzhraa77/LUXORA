import 'package:flutter/material.dart';
import 'core/app_colors.dart';
import 'screens/splash/splash_screen.dart';
<<<<<<< HEAD

void main() {
=======
import 'screens/home/favorites.dart'; // ✅ التصحيح هنا

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await loadFavorites(); // 🔥 تحميل الفافوريت قبل تشغيل الأبلكيشن

>>>>>>> 7feba44 (my work before pulling)
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        primaryColor: AppColors.primary,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
<<<<<<< HEAD
          
=======
>>>>>>> 7feba44 (my work before pulling)
        ),
        scaffoldBackgroundColor: Colors.transparent,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
<<<<<<< HEAD
          
        ),
    inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Colors.transparent,
    hintStyle: const TextStyle(color: Colors.grey),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(color: Colors.grey, width: 1),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(color: Colors.grey, width: 1),
    ),
  ),
      ),

      // 👈 أول صفحة
=======
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.transparent,
          hintStyle: const TextStyle(color: Colors.grey),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Colors.grey, width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Colors.grey, width: 1),
          ),
        ),
      ),

      /// 👈 زي ما انتي عايزة
>>>>>>> 7feba44 (my work before pulling)
      home: const SplashScreen(),
    );
  }
}