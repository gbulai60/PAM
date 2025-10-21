import 'package:flutter/material.dart';
import '../constants/colors.dart';

class CustomAppBar extends StatelessWidget {
  final String title;

  const CustomAppBar({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.bold,
              color: AppColors.white,
            ),
          ),
          Row(
            children: [
              _buildStatusIcon('assets/icons/signal.png'),
              const SizedBox(width: 5),
              _buildStatusIcon('assets/icons/wifi.png'),
              const SizedBox(width: 5),
              _buildStatusIcon('assets/icons/battery.png'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatusIcon(String assetPath) {
    return Image.asset(
      assetPath,
      width: 20,
      height: 12,
      fit: BoxFit.contain,
    );
  }
}
