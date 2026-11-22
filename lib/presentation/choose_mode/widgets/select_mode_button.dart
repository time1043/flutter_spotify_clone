import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_spotify_clone/core/configs/theme/app_colots.dart';
import 'package:flutter_svg/svg.dart';

class SelectModeButton extends StatelessWidget {
  final String iconPath;
  final String title;
  final VoidCallback onTap;
  final bool isSelected;

  const SelectModeButton({
    super.key,
    required this.iconPath,
    required this.title,
    required this.onTap,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: ClipOval(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Container(
                height: 80,
                width: 80,
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.primary.withValues(alpha: 0.7)
                      : Colors.white.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: SvgPicture.asset(iconPath, fit: BoxFit.none),
              ),
            ),
          ),
        ),
        const SizedBox(height: 15),
        Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w500,
            color: Colors.grey,
            fontSize: 17,
          ),
        ),
      ],
    );
  }
}
