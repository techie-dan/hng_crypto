import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hng_crypto/core/constants/app_colors.dart';
import 'package:hng_crypto/core/widgets/gradient_background.dart';
import 'package:hng_crypto/core/widgets/custom_error_widget.dart';
import 'package:hng_crypto/features/favorites/providers/favorites_provider.dart';
import 'package:hng_crypto/features/coin_list/widgets/coin_list_item.dart';
import 'package:hng_crypto/features/coin_detail/screens/coin_detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.backgroundCard,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.arrow_back_rounded,
                color: AppColors.textWhite,
              ),
            ),
          ),
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Favorites',
                style: TextStyle(
                  color: AppColors.textWhite,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Consumer<FavoritesProvider>(
                builder: (context, provider, child) {
                  return Text(
                    '${provider.favorites.length} coins',
                    style: TextStyle(
                      color: AppColors.textGrey,
                      fontSize: 12,
                    ),
                  );
                },
              ),
            ],
          ),
          actions: [
            Consumer<FavoritesProvider>(
              builder: (context, provider, child) {
                if (provider.favorites.isEmpty) {
                  return const SizedBox();
                }
                
                return IconButton(
                  onPressed: () {
                    _showClearDialog(context, provider);
                  },
                  icon: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.backgroundCard,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.delete_outline_rounded,
                      color: AppColors.lossRed,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
        body: Consumer<FavoritesProvider>(
          builder: (context, provider, child) {
            if (provider.favorites.isEmpty) {
              return EmptyStateWidget(
                message: 'No favorites yet\nTap the heart icon to add coins',
                icon: Icons.favorite_border_rounded,
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: provider.favorites.length,
              itemBuilder: (context, index) {
                final coin = provider.favorites[index];
                return CoinListItem(
                  coin: coin,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CoinDetailScreen(coin: coin),
                      ),
                    );
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }

  void _showClearDialog(BuildContext context, FavoritesProvider provider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.backgroundCard,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Text(
          'Clear Favorites',
          style: TextStyle(
            color: AppColors.textWhite,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(
          'Are you sure you want to remove all favorites?',
          style: TextStyle(
            color: AppColors.textGrey,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: TextStyle(
                color: AppColors.textGrey,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              provider.clearFavorites();
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.lossRed,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              'Clear All',
              style: TextStyle(
                color: AppColors.textWhite,
              ),
            ),
          ),
        ],
      ),
    );
  }
}