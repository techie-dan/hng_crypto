import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hng_crypto/core/constants/app_colors.dart';
import 'package:hng_crypto/crypto_traker.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Set system UI overlay style
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: AppColors.backgroundDark,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );
  
  runApp(const CryptoTraker());
}