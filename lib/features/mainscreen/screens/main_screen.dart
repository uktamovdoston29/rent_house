
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rent_house/core/color/app_colors.dart';
import 'package:rent_house/core/gen/assets.gen.dart';
import 'package:rent_house/features/mainscreen/cubit/main_cubit.dart';

class Mainscreen extends StatefulWidget {
  const Mainscreen({super.key});

  @override
  State<Mainscreen> createState() => _MainscreenState();
}

class _MainscreenState extends State<Mainscreen> {
  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<MainCubit>();
    final currentIndex = cubit.currentIndex;

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: cubit.screens[currentIndex],

      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(12, 0, 12, 10),
        child: Container(
          height: 72,
          padding: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(28),
            boxShadow: [
              BoxShadow(
                color: AppColors.black.withValues(alpha: 0.08),
                blurRadius: 24,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            children: [
              _NavButton(
                iconPath: Assets.icons.home,
                label: 'Asosiy',
                selected: currentIndex == 0,
                onTap: () => context.read<MainCubit>().changeIndex(0),
              ),
              _NavButton(
                iconPath: Assets.icons.discovery,
                label: 'Taqqos',
                selected: currentIndex == 1,
                onTap: () => context.read<MainCubit>().changeIndex(1),
              ),
              _NavButton(
                iconPath: Assets.icons.heart,
                label: 'Sevimli',
                selected: currentIndex == 2,
                onTap: () => context.read<MainCubit>().changeIndex(2),
              ),
              _NavButton(
                iconPath: Assets.icons.table,
                label: 'Bron',
                selected: currentIndex == 3,
                onTap: () => context.read<MainCubit>().changeIndex(3),
              ),
              _NavButton(
                iconPath: Assets.icons.profile,
                label: 'Profil',
                selected: currentIndex == 4,
                onTap: () => context.read<MainCubit>().changeIndex(4),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  const _NavButton({
    required this.iconPath,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String iconPath;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Center(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 260),
            curve: Curves.easeOutCubic,
            constraints: const BoxConstraints(
              minWidth: 0,
            ),
            padding: EdgeInsets.symmetric(
              horizontal: selected ? 5 : 0,
              vertical: 8,
            ),
            decoration: BoxDecoration(
              color: selected
                  ? AppColors.primary.withValues(alpha: 0.12)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(18),
            ),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(
                    iconPath,
                    width: 22,
                    height: 22,
                    colorFilter: ColorFilter.mode(
                      selected ? AppColors.primary : AppColors.grey,
                      BlendMode.srcIn,
                    ),
                  ),
                  AnimatedSize(
                    duration: const Duration(milliseconds: 260),
                    curve: Curves.easeOutCubic,
                    child: selected
                        ? Padding(
                            padding: const EdgeInsets.only(left: 4),
                            child: Text(
                              label,
                              maxLines: 1,
                              style: GoogleFonts.inter(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: AppColors.primary,
                              ),
                            ),
                          )
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
