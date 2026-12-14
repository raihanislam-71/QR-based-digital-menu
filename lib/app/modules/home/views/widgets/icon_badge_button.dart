import 'package:flutter/material.dart';
import '../../../../config/app_colors.dart';

class IconBadgeButton extends StatelessWidget {
  final IconData icon;
  final int count;
  final VoidCallback onTap;
  final double iconSize;

  const IconBadgeButton({
    super.key,
    required this.icon,
    required this.count,
    required this.onTap,
    this.iconSize = 28,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: const [BoxShadow(color: AppColors.black12, blurRadius: 8)],
          ),
          child: IconButton(
            onPressed: onTap,
            icon: Icon(icon, color: AppColors.black, size: iconSize),
          ),
        ),
        if (count > 0)
          Positioned(
            right: 6,
            top: 2,
            child: Container(
              padding: const EdgeInsets.all(6),
              decoration: const BoxDecoration(
                color: AppColors.redAccent,
                shape: BoxShape.circle,
              ),
              child: Text(
                "$count",
                style: const TextStyle(
                  fontSize: 10,
                  color: AppColors.white,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
      ],
    );
  }
}
