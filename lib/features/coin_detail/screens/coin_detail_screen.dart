import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:hng_crypto/data/models/coin_model.dart';
import 'package:hng_crypto/core/constants/app_colors.dart';
import 'package:hng_crypto/core/widgets/gradient_background.dart';
import 'package:hng_crypto/core/widgets/custom_loading_widget.dart';
import 'package:hng_crypto/core/widgets/custom_error_widget.dart';
import 'package:hng_crypto/core/utilities/format_helper.dart';
import 'package:hng_crypto/features/coin_detail/providers/coin_detail_provider.dart';
import 'package:hng_crypto/features/coin_detail/widgets/price_chart.dart';
import 'package:hng_crypto/features/coin_detail/widgets/coin_stats_card.dart';
import 'package:hng_crypto/features/favorites/providers/favorites_provider.dart';

class CoinDetailScreen extends StatefulWidget {
  final CoinModel coin;

  const CoinDetailScreen({
    super.key,
    required this.coin,
  });

  @override
  State<CoinDetailScreen> createState() => _CoinDetailScreenState();
}

class _CoinDetailScreenState extends State<CoinDetailScreen> {
  final List<Map<String, dynamic>> timeframes = [
    {'label': '24H', 'days': 1},
    {'label': '7D', 'days': 7},
    {'label': '30D', 'days': 30},
    {'label': '1Y', 'days': 365},
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CoinDetailProvider>().fetchCoinDetail(widget.coin.id);
    });
  }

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
          actions: [
            Consumer<FavoritesProvider>(
              builder: (context, favProvider, child) {
                final isFavorite = favProvider.isFavorite(widget.coin.id);
                return IconButton(
                  onPressed: () {
                    favProvider.toggleFavorite(widget.coin);
                  },
                  icon: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.backgroundCard,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: isFavorite
                          ? AppColors.accentPink
                          : AppColors.textWhite,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
        body: Consumer<CoinDetailProvider>(
          builder: (context, provider, child) {
            if (provider.isLoading) {
              return const CustomLoadingWidget();
            }

            if (provider.hasError) {
              return CustomErrorWidget(
                message: provider.errorMessage,
                onRetry: () =>
                    provider.fetchCoinDetail(widget.coin.id),
              );
            }

            final coinDetail = provider.coinDetail;
            if (coinDetail == null) {
              return const Center(child: Text('No data available'));
            }

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  _buildHeader(coinDetail),
                  const SizedBox(height: 24),

                  // Price Info
                  _buildPriceInfo(coinDetail),
                  const SizedBox(height: 24),

                  // Chart Timeframe Selector
                  _buildTimeframeSelector(provider),
                  const SizedBox(height: 16),

                  // Chart
                  provider.isChartLoading
                      ? const CustomLoadingWidget()
                      : PriceChart(
                          chartData: provider.chartData,
                          isPriceUp: coinDetail.isPriceUp,
                        ),
                  const SizedBox(height: 24),

                  // Stats Grid
                  _buildStatsGrid(coinDetail),
                  const SizedBox(height: 24),

                  // Description
                  _buildDescription(coinDetail),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader(coinDetail) {
    return Row(
      children: [
        CachedNetworkImage(
          imageUrl: coinDetail.image,
          width: 60,
          height: 60,
          placeholder: (context, url) => Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: AppColors.backgroundLight,
              borderRadius: BorderRadius.circular(30),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                coinDetail.name,
                style: TextStyle(
                  color: AppColors.textWhite,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                coinDetail.symbol.toUpperCase(),
                style: TextStyle(
                  color: AppColors.textGrey,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        if (coinDetail.marketCapRank != null)
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '#${coinDetail.marketCapRank}',
              style: TextStyle(
                color: AppColors.textWhite,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildPriceInfo(coinDetail) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppColors.cardGradient,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.backgroundLight,
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Text(
            'Current Price',
            style: TextStyle(
              color: AppColors.textGrey,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            FormatHelper.formatPrice(coinDetail.currentPrice),
            style: TextStyle(
              color: AppColors.textWhite,
              fontSize: 36,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
            decoration: BoxDecoration(
              color: coinDetail.isPriceUp
                  ? const Color.fromARGB(80, 0, 217, 159)
                  : const Color.fromARGB(80, 255, 107, 147),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  coinDetail.isPriceUp
                      ? Icons.trending_up_rounded
                      : Icons.trending_down_rounded,
                  color: coinDetail.isPriceUp
                      ? AppColors.profitGreen
                      : AppColors.lossRed,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  FormatHelper.formatPercentage(
                    coinDetail.priceChangePercentage24h,
                  ),
                  style: TextStyle(
                    color: coinDetail.isPriceUp
                        ? AppColors.profitGreen
                        : AppColors.lossRed,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 4),
                Text(
                  '(24h)',
                  style: TextStyle(
                    color: coinDetail.isPriceUp
                        ? AppColors.profitGreen
                        : AppColors.lossRed,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeframeSelector(CoinDetailProvider provider) {
    return Row(
      children: timeframes.map((timeframe) {
        final isSelected = provider.selectedDays == timeframe['days'];
        return Expanded(
          child: GestureDetector(
            onTap: () {
              provider.changeTimeframe(
                widget.coin.id,
                timeframe['days'] as int,
              );
            },
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                gradient: isSelected
                    ? AppColors.primaryGradient
                    : null,
                color: isSelected ? null : AppColors.backgroundCard,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isSelected
                      ? Colors.transparent
                      : AppColors.backgroundLight,
                  width: 1,
                ),
              ),
              child: Text(
                timeframe['label'] as String,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.textWhite,
                  fontSize: 14,
                  fontWeight: isSelected
                      ? FontWeight.bold
                      : FontWeight.w500,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildStatsGrid(coinDetail) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.5,
      children: [
        CoinStatsCard(
          label: 'Market Cap',
          value: FormatHelper.formatMarketCap(coinDetail.marketCap),
          icon: Icons.trending_up,
        ),
        CoinStatsCard(
          label: '24h High',
          value: FormatHelper.formatPrice(coinDetail.high24h ?? 0),
          icon: Icons.arrow_upward,
        ),
        CoinStatsCard(
          label: '24h Low',
          value: FormatHelper.formatPrice(coinDetail.low24h ?? 0),
          icon: Icons.arrow_downward,
        ),
        CoinStatsCard(
          label: 'Circulating Supply',
          value: FormatHelper.formatNumber(coinDetail.circulatingSupply),
          icon: Icons.monetization_on,
        ),
      ],
    );
  }

  Widget _buildDescription(coinDetail) {
    if (coinDetail.description.isEmpty) {
      return const SizedBox();
    }

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppColors.cardGradient,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.backgroundLight,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'About ${coinDetail.name}',
            style: TextStyle(
              color: AppColors.textWhite,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            FormatHelper.removeHtmlTags(coinDetail.description),
            style: TextStyle(
              color: AppColors.textGrey,
              fontSize: 14,
              height: 1.6,
            ),
            maxLines: 5,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}