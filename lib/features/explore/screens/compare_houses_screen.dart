import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rent_house/core/color/app_colors.dart';
import 'package:rent_house/features/home/model/house_model.dart';

class CompareHousesScreen extends StatelessWidget {
  const CompareHousesScreen({
    super.key,
    required this.first,
    required this.second,
  });

  final HouseModel first;
  final HouseModel second;

  @override
  Widget build(BuildContext context) {
    final cheaperIsFirst = first.price <= second.price;
    final betterRatedIsFirst = first.rating >= second.rating;
    final priceDiff = (first.price - second.price).abs();
    final ratingDiff = (first.rating - second.rating).abs();

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Text(
          'Uylarni solishtirish',
          style: GoogleFonts.inter(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.secondaryblack,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        children: [
          Row(
            children: [
              Expanded(child: _HouseHeader(house: first, label: '1-uy')),
              const SizedBox(width: 12),
              Expanded(child: _HouseHeader(house: second, label: '2-uy')),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Qisqa farq',
                  style: GoogleFonts.inter(
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                    color: AppColors.secondaryblack,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  priceDiff == 0
                      ? 'Narxlari bir xil.'
                      : cheaperIsFirst
                      ? '1-uy \$$priceDiff arzonroq.'
                      : '2-uy \$$priceDiff arzonroq.',
                  style: GoogleFonts.inter(fontSize: 13, color: AppColors.secondaryblack),
                ),
                const SizedBox(height: 4),
                Text(
                  ratingDiff == 0
                      ? 'Reytinglari bir xil.'
                      : betterRatedIsFirst
                      ? '1-uy reytingi ${ratingDiff.toStringAsFixed(1)} ball yuqori.'
                      : '2-uy reytingi ${ratingDiff.toStringAsFixed(1)} ball yuqori.',
                  style: GoogleFonts.inter(fontSize: 13, color: AppColors.secondaryblack),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _CompareTable(
            first: first,
            second: second,
            cheaperIsFirst: cheaperIsFirst,
            betterRatedIsFirst: betterRatedIsFirst,
          ),
        ],
      ),
    );
  }
}

class _HouseHeader extends StatelessWidget {
  const _HouseHeader({required this.house, required this.label});

  final HouseModel house;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(
            house.image,
            height: 120,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              height: 120,
              color: AppColors.secondarygrey,
              alignment: Alignment.center,
              child: const Icon(Icons.home_outlined, size: 36),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  house.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.secondaryblack,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CompareTable extends StatelessWidget {
  const _CompareTable({
    required this.first,
    required this.second,
    required this.cheaperIsFirst,
    required this.betterRatedIsFirst,
  });

  final HouseModel first;
  final HouseModel second;
  final bool cheaperIsFirst;
  final bool betterRatedIsFirst;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          _row(
            title: 'Narx',
            left: '\$${first.price}/oy',
            right: '\$${second.price}/oy',
            leftBetter: cheaperIsFirst && first.price != second.price,
            rightBetter: !cheaperIsFirst && first.price != second.price,
          ),
          Divider(height: 1, color: AppColors.secondarygrey),
          _row(
            title: 'Reyting',
            left: first.rating.toStringAsFixed(1),
            right: second.rating.toStringAsFixed(1),
            leftBetter: betterRatedIsFirst && first.rating != second.rating,
            rightBetter: !betterRatedIsFirst && first.rating != second.rating,
          ),
          Divider(height: 1, color: AppColors.secondarygrey),
          _row(
            title: 'Manzil',
            left: first.locationName,
            right: second.locationName,
          ),
        ],
      ),
    );
  }

  Widget _row({
    required String title,
    required String left,
    required String right,
    bool leftBetter = false,
    bool rightBetter = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      child: Column(
        children: [
          Text(
            title,
            style: GoogleFonts.inter(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.grey,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(child: _value(left, leftBetter)),
              const SizedBox(width: 8),
              Expanded(child: _value(right, rightBetter)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _value(String text, bool better) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      decoration: BoxDecoration(
        color: better
            ? const Color(0xFFECFDF3)
            : const Color(0xFFF3F4F6),
        borderRadius: BorderRadius.circular(10),
        border: better
            ? Border.all(color: const Color(0xFF12B76A))
            : null,
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: GoogleFonts.inter(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: better ? const Color(0xFF027A48) : AppColors.secondaryblack,
        ),
      ),
    );
  }
}
