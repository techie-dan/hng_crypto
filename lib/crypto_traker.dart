import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/constants/app_colors.dart';
import 'features/coin_list/providers/coin_list_provider.dart';
import 'features/coin_detail/providers/coin_detail_provider.dart';
import 'features/favorites/providers/favorites_provider.dart';
import 'features/coin_list/screens/coin_list_screen.dart';


class CryptoTraker extends StatelessWidget {
  const CryptoTraker({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CoinListProvider()),
        ChangeNotifierProvider(create: (_) => CoinDetailProvider()),
        ChangeNotifierProvider(
          create: (_) => FavoritesProvider()..loadFavorites(),
        ),
      ],
      child: MaterialApp(
        title: 'Crypto Tracker',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: AppColors.backgroundDark,
          primaryColor: AppColors.primaryPurple,
          colorScheme: ColorScheme.dark(
            primary: AppColors.primaryPurple,
            secondary: AppColors.accentCyan,
           
            surface: AppColors.backgroundCard,
          ),
          fontFamily: 'System',
          textTheme: const TextTheme(
            displayLarge: TextStyle(
              color: AppColors.textWhite,
              fontWeight: FontWeight.bold,
            ),
            bodyLarge: TextStyle(
              color: AppColors.textWhite,
            ),
            bodyMedium: TextStyle(
              color: AppColors.textGrey,
            ),
          ),
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.transparent,
            elevation: 0,
            iconTheme: IconThemeData(color: AppColors.textWhite),
          ),
        ),
        home: const CoinListScreen(),
      ),
    );
  }
}