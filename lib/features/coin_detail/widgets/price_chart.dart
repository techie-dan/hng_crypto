import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:hng_crypto/data/models/coin_detail_model.dart';
import 'package:hng_crypto/core/constants/app_colors.dart';
import 'package:hng_crypto/core/utilities/format_helper.dart';

class PriceChart extends StatelessWidget {
  final List<ChartData> chartData;
  final bool isPriceUp;

  const PriceChart({
    super.key,
    required this.chartData,
    required this.isPriceUp,
  });

  @override
  Widget build(BuildContext context) {
    if (chartData.isEmpty) {
      return const SizedBox();
    }

    final spots = chartData
        .asMap()
        .entries
        .map((entry) => FlSpot(
              entry.key.toDouble(),
              entry.value.price,
            ))
        .toList();

    final minPrice = chartData.map((e) => e.price).reduce((a, b) => a < b ? a : b);
    final maxPrice = chartData.map((e) => e.price).reduce((a, b) => a > b ? a : b);
    final priceRange = maxPrice - minPrice;
    final padding = priceRange * 0.1;

    return Container(
      height: 250,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: AppColors.cardGradient,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.backgroundLight,
          width: 1,
        ),
      ),
      child: LineChart(
        LineChartData(
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval: priceRange / 4,
            getDrawingHorizontalLine: (value) {
              return FlLine(
                color: AppColors.chartGridColor,
                strokeWidth: 1,
                dashArray: [5, 5],
              );
            },
          ),
          titlesData: FlTitlesData(
            show: true,
            rightTitles: AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            topTitles: AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 60,
                getTitlesWidget: (value, meta) {
                  return Text(
                    FormatHelper.formatPrice(value),
                    style: TextStyle(
                      color: AppColors.textGrey,
                      fontSize: 10,
                    ),
                  );
                },
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 30,
                interval: (chartData.length / 5).floorToDouble(),
                getTitlesWidget: (value, meta) {
                  if (value.toInt() >= chartData.length) return const SizedBox();
                  
                  final date = chartData[value.toInt()].timestamp;
                  return Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(
                      '${date.month}/${date.day}',
                      style: TextStyle(
                        color: AppColors.textGrey,
                        fontSize: 10,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          borderData: FlBorderData(show: false),
          minY: minPrice - padding,
          maxY: maxPrice + padding,
          lineBarsData: [
            LineChartBarData(
              spots: spots,
              isCurved: true,
              color: isPriceUp ? AppColors.chartLineGreen : AppColors.chartLineRed,
              barWidth: 3,
              isStrokeCapRound: true,
              dotData: FlDotData(show: false),
              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  colors: [
                    (isPriceUp ? AppColors.chartLineGreen : AppColors.chartLineRed)
                        ,
                    (isPriceUp ? AppColors.chartLineGreen : AppColors.chartLineRed)
                        ,
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ],
          lineTouchData: LineTouchData(
            touchTooltipData: LineTouchTooltipData(
              // tooltipBgColor: AppColors.backgroundCard,
              tooltipBorder: BorderSide(
                color: isPriceUp ? AppColors.chartLineGreen : AppColors.chartLineRed,
                width: 2,
              ),
              getTooltipItems: (touchedSpots) {
                return touchedSpots.map((spot) {
                  final date = chartData[spot.x.toInt()].timestamp;
                  return LineTooltipItem(
                    '${FormatHelper.formatPrice(spot.y)}\n${FormatHelper.formatDate(date)}',
                    TextStyle(
                      color: AppColors.textWhite,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  );
                }).toList();
              },
            ),
            handleBuiltInTouches: true,
            getTouchedSpotIndicator: (barData, spotIndexes) {
              return spotIndexes.map((index) {
                return TouchedSpotIndicatorData(
                  FlLine(
                    color: isPriceUp
                        ? AppColors.chartLineGreen
                        : AppColors.chartLineRed,
                    strokeWidth: 2,
                    dashArray: [5, 5],
                  ),
                  FlDotData(
                    show: true,
                    getDotPainter: (spot, percent, barData, index) {
                      return FlDotCirclePainter(
                        radius: 6,
                        color: AppColors.textWhite,
                        strokeWidth: 2,
                        strokeColor: isPriceUp
                            ? AppColors.chartLineGreen
                            : AppColors.chartLineRed,
                      );
                    },
                  ),
                );
              }).toList();
            },
          ),
        ),
      ),
    );
  }
}