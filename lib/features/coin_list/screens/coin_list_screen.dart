import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hng_crypto/core/constants/app_colors.dart';
import 'package:hng_crypto/core/widgets/custom_loading_widget.dart';
import 'package:hng_crypto/core/widgets/custom_error_widget.dart';
import 'package:hng_crypto/core/widgets/gradient_background.dart';
import 'package:hng_crypto/features/coin_list/providers/coin_list_provider.dart';
import 'package:hng_crypto/features/coin_list/widgets/coin_list_item.dart';
import 'package:hng_crypto/features/coin_list/widgets/search_bar_widget.dart';
import 'package:hng_crypto/features/favorites/screens/favorites_screen.dart';
import 'package:hng_crypto/features/coin_detail/screens/coin_detail_screen.dart';


class CoinListScreen extends StatefulWidget{
  const CoinListScreen({super.key});

  @override
  State<CoinListScreen> createState() => _CoinListScreenState();
}

class _CoinListScreenState extends State<CoinListScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch coins on initialization
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CoinListProvider>().fetchCoins();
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
          title: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.currency_bitcoin,
                  color: AppColors.textWhite,
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Crypto Tracker',
                    style: TextStyle(
                      color: AppColors.textWhite,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Track your crypto assets',
                    style: TextStyle(
                      color: AppColors.textGrey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
          actions: [
            IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const FavoritesScreen(),
                  ),
                );
              },
              icon: Icon(
                Icons.favorite,
                color: AppColors.accentPink,
              ),
            ),
          ],
        ),
        body: Consumer<CoinListProvider>(
          builder: (context, provider, child) {
            return Column(
              children: [
                // Search Bar
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: SearchBarWidget(
                    onChanged: provider.searchCoins,
                    onClear: provider.searchQuery.isNotEmpty
                        ? () {
                            provider.clearSearch();
                          }
                        : null,
                  ),
                ),
                
                // Content
                Expanded(
                  child: _buildContent(provider),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildContent(CoinListProvider provider) {
    if (provider.isLoading) {
      return const CoinListShimmer();
    }

    if (provider.hasError) {
      return CustomErrorWidget(
        message: provider.errorMessage,
        onRetry: () => provider.fetchCoins(),
      );
    }

    if (provider.isEmpty) {
      return EmptyStateWidget(
        message: 'No coins found',
        icon: Icons.search_off_rounded,
      );
    }

    if (provider.coins.isEmpty && provider.searchQuery.isNotEmpty) {
      return EmptyStateWidget(
        message: 'No results for "${provider.searchQuery}"',
        icon: Icons.search_off_rounded,
      );
    }

    return RefreshIndicator(
      onRefresh: provider.refreshCoins,
      backgroundColor: AppColors.backgroundCard,
      color: AppColors.primaryPurple,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: provider.coins.length,
        itemBuilder: (context, index) {
          final coin = provider.coins[index];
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
      ),
    );
  }
}