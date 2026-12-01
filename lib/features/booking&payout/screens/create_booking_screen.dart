import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rent_house/core/color/app_colors.dart';
import 'package:rent_house/core/widgets/app_buton.dart';
import 'package:rent_house/features/booking&payout/services/booking_service.dart';
import 'package:rent_house/features/home/model/house_model.dart';

class CreateBookingScreen extends StatefulWidget {
  const CreateBookingScreen({super.key, required this.house});

  final HouseModel house;

  @override
  State<CreateBookingScreen> createState() => _CreateBookingScreenState();
}

class _CreateBookingScreenState extends State<CreateBookingScreen> {
  DateTime _startDate = DateTime.now().add(const Duration(days: 1));
  int _months = 1;
  bool _isSaving = false;

  DateTime get _endDate =>
      DateTime(_startDate.year, _startDate.month + _months, _startDate.day);

  int get _total => widget.house.price * _months;

  String _format(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    return '$day.$month.${date.year}';
  }

  Future<void> _pickStartDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _startDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365 * 2)),
    );
    if (picked != null) {
      setState(() => _startDate = picked);
    }
  }

  Future<void> _confirmPayment() async {
    if (_isSaving) return;
    setState(() => _isSaving = true);
    try {
      await BookingService.createBooking(
        house: widget.house,
        startDate: _startDate,
        months: _months,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Colors.green,
          content: Text('Bron muvaffaqiyatli tasdiqlandi'),
        ),
      );
      Navigator.pop(context, true);
    } catch (_) {
      if (!mounted) return;
      setState(() => _isSaving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Colors.red,
          content: Text('Bron qilishda xatolik. Qayta urinib ko‘ring'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final house = widget.house;

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Text(
          'Bron qilish',
          style: GoogleFonts.inter(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.secondaryblack,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        children: [
          Container(
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.horizontal(
                    left: Radius.circular(16),
                  ),
                  child: Image.network(
                    house.image,
                    width: 96,
                    height: 96,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      width: 96,
                      height: 96,
                      color: AppColors.secondarygrey,
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          house.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.inter(
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          house.locationName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: AppColors.grey,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '\$${house.price}/oy',
                          style: GoogleFonts.inter(
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Ijara muddati',
                  style: GoogleFonts.inter(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    'Boshlanish',
                    style: GoogleFonts.inter(fontSize: 13, color: AppColors.grey),
                  ),
                  subtitle: Text(
                    _format(_startDate),
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  trailing: Icon(Icons.event, color: AppColors.primary),
                  onTap: _pickStartDate,
                ),
                Text(
                  'Necha oy',
                  style: GoogleFonts.inter(fontSize: 13, color: AppColors.grey),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: List.generate(6, (index) {
                    final value = index + 1;
                    final selected = _months == value;
                    return ChoiceChip(
                      label: Text('$value oy'),
                      selected: selected,
                      onSelected: (_) => setState(() => _months = value),
                      selectedColor: AppColors.primary.withValues(alpha: 0.15),
                      labelStyle: GoogleFonts.inter(
                        fontWeight: FontWeight.w600,
                        color: selected
                            ? AppColors.primary
                            : AppColors.secondaryblack,
                      ),
                      side: BorderSide(
                        color: selected
                            ? AppColors.primary
                            : AppColors.secondarygrey,
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 12),
                Text(
                  'Tugash: ${_format(_endDate)}',
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    color: AppColors.secondaryblack,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _Card(
            child: Column(
              children: [
                _priceRow('Oyiga', '\$${house.price}'),
                const SizedBox(height: 8),
                _priceRow('Muddat', '$_months oy'),
                const Divider(height: 24),
                _priceRow('Jami to‘lov', '\$$_total', emphasize: true),
              ],
            ),
          ),
          const SizedBox(height: 24),
          AppButonWidget(
            text: 'To‘lovni tasdiqlash',
            isLoading: _isSaving,
            onTap: _confirmPayment,
          ),
        ],
      ),
    );
  }

  Widget _priceRow(String label, String value, {bool emphasize = false}) {
    return Row(
      children: [
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: emphasize ? 16 : 14,
            fontWeight: emphasize ? FontWeight.w700 : FontWeight.w400,
            color: AppColors.secondaryblack,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: GoogleFonts.inter(
            fontSize: emphasize ? 18 : 14,
            fontWeight: FontWeight.w700,
            color: emphasize ? AppColors.primary : AppColors.secondaryblack,
          ),
        ),
      ],
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: child,
    );
  }
}
