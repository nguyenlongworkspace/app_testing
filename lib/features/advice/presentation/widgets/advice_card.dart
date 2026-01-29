import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AdviceCard extends StatelessWidget {
  final int id;
  final String advice;

  const AdviceCard({super.key, required this.id, required this.advice});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFF0F0F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: const BoxDecoration(
              color: Color(0xFFF5F9FF),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.info_outline,
              size: 20,
              color: Color(0xFF2E7DFF),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            "Today's Advice",
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF666666),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            advice,
            style: GoogleFonts.inter(
              fontSize: 16,
              color: const Color(0xFF999999),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            "ID : $id",
            style: GoogleFonts.inter(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
