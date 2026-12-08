import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rent_house/core/color/app_colors.dart';
import 'package:rent_house/core/gen/assets.gen.dart';
import 'package:rent_house/features/booking&payout/screens/create_booking_screen.dart';
import 'package:rent_house/features/home/model/house_model.dart';
import 'package:rent_house/features/map/screens/map_screen.dart';
import 'package:rent_house/utils/services/hive_service.dart';
import 'package:url_launcher/url_launcher.dart';

const _audienceLabels = {
  'boys': 'Bollarga',
  'girls': 'Qizlarga',
  'students': 'Studentlarga',
  'family': 'Oilaga',
  'foreigners': 'Chet elliklarga',
};

IconData _amenityIcon(String text) {
  final t = text.toLowerCase();
  if (t.contains('wifi') || t.contains('wi-fi') || t.contains('internet')) {
    return Icons.wifi;
  }
  if (t.contains('konditsioner')) return Icons.ac_unit;
  if (t.contains('muzlatgich')) return Icons.kitchen;
  if (t.contains('kir') || t.contains('yuvish')) {
    return Icons.local_laundry_service;
  }
  if (t.contains('televizor') || t.contains('tv')) return Icons.tv;
  if (t.contains('divan') || t.contains('krovat') || t.contains('karavot')) {
    return Icons.bed_outlined;
  }
  if (t.contains('plita') || t.contains('gaz')) {
    return Icons.local_fire_department_outlined;
  }
  if (t.contains('shkaf')) return Icons.checkroom;
  return Icons.check_circle_outline;
}

String _buildDescription(HouseModel h) {
  final parts = <String>[];
  parts.add(
    '${h.rooms > 0 ? '${h.rooms} xonali ' : ''}uy'
    '${h.locationName.isNotEmpty ? ', ${h.locationName}' : ''}.',
  );
  final aud = h.audience.map((a) => _audienceLabels[a] ?? a).toList();
  if (aud.isNotEmpty) parts.add('${aud.join(', ')} mos.');
  if (h.amenities.isNotEmpty) {
    parts.add('Uyda mavjud: ${h.amenities.join(', ')}.');
  }
  return parts.join(' ');
}

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.house});

  final HouseModel house;

  Future<void> _call(BuildContext context, String phone) async {
    final ok = await launchUrl(Uri(scheme: 'tel', path: phone));
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Qo‘ng‘iroq qilib bo‘lmadi')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: AppColors.black,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _HeaderImage(house: house),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              house.name,
                              style: GoogleFonts.inter(
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                                color: AppColors.black,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                SvgPicture.asset(
                                  Assets.icons.destination,
                                  width: 18,
                                  colorFilter: ColorFilter.mode(
                                    AppColors.primary,
                                    BlendMode.srcIn,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Expanded(
                                  child: Text(
                                    house.locationName,
                                    style: GoogleFonts.inter(
                                      fontSize: 14,
                                      color: AppColors.black,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: RichText(
                          text: TextSpan(
                            text: '\$${house.price}',
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                            children: [
                              TextSpan(
                                text: '/oy',
                                style: GoogleFonts.inter(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.black,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.orange, size: 18),
                      const SizedBox(width: 6),
                      Text(
                        house.rating.toStringAsFixed(1),
                        style: GoogleFonts.inter(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          color: AppColors.black,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      _InfoBox(
                        icon: Icons.meeting_room_outlined,
                        label:
                            house.rooms > 0 ? '${house.rooms} xona' : 'Xona: -',
                      ),
                      const SizedBox(width: 10),
                      _InfoBox(
                        icon: Icons.photo_library_outlined,
                        label: '${house.allImages.length} rasm',
                      ),
                      const SizedBox(width: 10),
                      _InfoBox(
                        icon: Icons.chair_outlined,
                        label: '${house.amenities.length} sharoit',
                      ),
                    ],
                  ),
                  if (house.audience.isNotEmpty) ...[
                    const SizedBox(height: 24),
                    const _SectionTitle('Kimlar uchun'),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: house.audience
                          .map(
                            (a) => Chip(
                              label: Text(_audienceLabels[a] ?? a),
                              backgroundColor:
                                  AppColors.primary.withValues(alpha: 0.1),
                              labelStyle: GoogleFonts.inter(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: AppColors.primary,
                              ),
                              side: BorderSide.none,
                            ),
                          )
                          .toList(),
                    ),
                  ],
                  const SizedBox(height: 24),
                  const _SectionTitle('Tavsif'),
                  const SizedBox(height: 8),
                  Text(
                    _buildDescription(house),
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      color: AppColors.black,
                      height: 1.6,
                    ),
                  ),
                  if (house.amenities.isNotEmpty) ...[
                    const SizedBox(height: 24),
                    const _SectionTitle('Sharoitlar'),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: house.amenities
                          .map(
                            (a) => Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF9FAFB),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: const Color(0xFFE5E7EB),
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    _amenityIcon(a),
                                    size: 18,
                                    color: AppColors.primary,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    a,
                                    style: GoogleFonts.inter(
                                      fontSize: 13,
                                      color: AppColors.black,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ],
                  if (house.hasLocation) ...[
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        icon: const Icon(Icons.map_outlined),
                        label: const Text('Xaritada ko‘rish'),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => MapScreen(
                              lat: house.latitude!,
                              long: house.longitude!,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      if (house.ownerPhone.isNotEmpty) ...[
                        OutlinedButton(
                          onPressed: () => _call(context, house.ownerPhone),
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size(56, 52),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          child: const Icon(Icons.call_outlined),
                        ),
                        const SizedBox(width: 10),
                      ],
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    CreateBookingScreen(house: house),
                              ),
                            );
                          },
                          child: Text(
                            'Bron qilish',
                            style: GoogleFonts.inter(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Text(
        text,
        style: GoogleFonts.inter(
          fontSize: 16,
          color: AppColors.black,
          fontWeight: FontWeight.w700,
        ),
      );
}

class _InfoBox extends StatelessWidget {
  const _InfoBox({required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) => Expanded(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: const Color(0xFFF9FAFB),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Icon(icon, color: AppColors.primary),
              const SizedBox(height: 4),
              Text(
                label,
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.black,
                ),
              ),
            ],
          ),
        ),
      );
}

class _HeaderImage extends StatefulWidget {
  const _HeaderImage({required this.house});

  final HouseModel house;

  @override
  State<_HeaderImage> createState() => _HeaderImageState();
}

class _HeaderImageState extends State<_HeaderImage> {
  final _controller = PageController();
  int _page = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isFavourite = HiveService.isFavourite(widget.house.id);
    final images = widget.house.allImages;

    return Stack(
      children: [
        AspectRatio(
          aspectRatio: 16 / 10,
          child: ClipRRect(
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(24),
              bottomRight: Radius.circular(24),
            ),
            child: images.isEmpty
                ? Container(
                    color: AppColors.secondarygrey,
                    child: const Center(
                      child: Icon(Icons.home_outlined, size: 56),
                    ),
                  )
                : PageView.builder(
                    controller: _controller,
                    itemCount: images.length,
                    onPageChanged: (i) => setState(() => _page = i),
                    itemBuilder: (_, i) => Image.network(
                      images[i],
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) =>
                          Container(color: AppColors.secondarygrey),
                    ),
                  ),
          ),
        ),
        if (images.length > 1)
          Positioned(
            bottom: 16,
            left: 16,
            child: Row(
              children: List.generate(
                images.length,
                (i) => AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.only(right: 5),
                  width: _page == i ? 20 : 7,
                  height: 7,
                  decoration: BoxDecoration(
                    color: _page == i
                        ? Colors.white
                        : Colors.white.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ),
        Positioned(
          bottom: 16,
          right: 16,
          child: InkWell(
            onTap: () async {
              if (HiveService.isFavourite(widget.house.id)) {
                await HiveService.removeFromFavourites(widget.house.id);
              } else {
                await HiveService.addToFavourites(widget.house);
              }
              setState(() {});
            },
            child: CircleAvatar(
              radius: 20,
              backgroundColor: Colors.white,
              child: Icon(
                isFavourite ? Icons.favorite : Icons.favorite_border,
                color: isFavourite ? Colors.red : AppColors.primary,
              ),
            ),
          ),
        ),
      ],
    );
  }
}