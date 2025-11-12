import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:provider/provider.dart';
import 'package:hng_crypto/data/models/coin_model.dart';
import 'package:hng_crypto/core/constants/app_colors.dart';
import 'package:hng_crypto/core/utilities/format_helper.dart';
import 'package:hng_crypto/features/favorites/providers/favorites_provider.dart';

class CoinListItem extends StatelessWidget {
  final CoinModel coin;
  final VoidCallback onTap;

  const CoinListItem({
    super.key,
    required this.coin,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final favoritesProvider = Provider.of<FavoritesProvider>(context);
    final isFavorite = favoritesProvider.isFavorite(coin.id);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: AppColors.cardGradient,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColors.backgroundLight,
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.primaryPurple,
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            // Rank Badge
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  '${coin.marketCapRank}',
                  style: TextStyle(
                    color: AppColors.textWhite,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            
            // Coin Image
            CachedNetworkImage(
              imageUrl: coin.image,
              width: 40,
              height: 40,
              placeholder: (context, url) => Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.backgroundLight,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              errorWidget: (context, url, error) => Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.backgroundLight,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Icon(
                  Icons.currency_bitcoin,
                  color: AppColors.textGrey,
                ),
              ),
            ),
            const SizedBox(width: 12),
            
            // Coin Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    coin.name,
                    style: TextStyle(
                      color: AppColors.textWhite,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    coin.symbol.toUpperCase(),
                    style: TextStyle(
                      color: AppColors.textGrey,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            
            // Price Info
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  FormatHelper.formatPrice(coin.currentPrice),
                  style: TextStyle(
                    color: AppColors.textWhite,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: coin.isPriceUp
                        ? const Color.fromARGB(80, 0, 217, 159)
                        : const Color.fromARGB(80, 255, 107, 147),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        coin.isPriceUp
                            ? Icons.arrow_upward_rounded
                            : Icons.arrow_downward_rounded,
                        size: 12,
                        color: coin.isPriceUp
                            ? AppColors.profitGreen
                            : AppColors.lossRed,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        FormatHelper.formatPercentage(
                          coin.priceChangePercentage24h,
                        ),
                        style: TextStyle(
                          color: coin.isPriceUp
                              ? AppColors.profitGreen
                              : AppColors.lossRed,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),          
            // Favorite Button
            IconButton(
              onPressed: () {
                favoritesProvider.toggleFavorite(coin);
              },
              icon: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                color: isFavorite ? AppColors.accentPink : AppColors.textGrey,
                size: 24,
              ),
            ),
          ],
        ),
      ),
    );
  }
}