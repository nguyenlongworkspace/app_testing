import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/widgets/action_card.dart';
import '../providers/gps_provider.dart';

class GPSSheetContent extends HookConsumerWidget {
  const GPSSheetContent({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gpsState = ref.watch(gpsProvider);
    final gpsNotifier = ref.read(gpsProvider.notifier);

    // Using a Column but ensuring it's part of the scrollable in the parent if needed.
    // However, to make it independently draggable if used alone, we can use a ListView.
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "GPS",
                style: GoogleFonts.inter(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SvgPicture.asset(
                'assets/images/map-pin-line.svg',
                width: 28,
                height: 28,
                colorFilter: const ColorFilter.mode(
                  Colors.black,
                  BlendMode.srcIn,
                ),
              ),
            ],
          ),
        ),
        const Divider(height: 1, color: Color(0x0A000000)),
        const SizedBox(height: 20),
        Container(
          width: double.infinity,
          margin: const EdgeInsets.symmetric(horizontal: 24),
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
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: const BoxDecoration(
                  color: Color(0xFFF5F9FF),
                  shape: BoxShape.circle,
                ),
                child: SvgPicture.asset(
                  'assets/images/map-pin-line.svg',
                  width: 20,
                  height: 20,
                  colorFilter: const ColorFilter.mode(
                    Color(0xFF2E7DFF),
                    BlendMode.srcIn,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                "MY LOCATION",
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF666666),
                ),
              ),
              const SizedBox(height: 49),
              if (!gpsState.isGpsEnabled)
                const Text(
                  "GPS Disabled",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppConstants.primaryRed,
                  ),
                )
              else if (!gpsState.isRunning)
                Text(
                  "Standby",
                  style: GoogleFonts.inter(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF00A320),
                  ),
                )
              else
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: "Lat : ",
                            style: GoogleFonts.inter(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppConstants.primaryBlue,
                            ),
                          ),
                          TextSpan(
                            text: gpsState.latitude.toStringAsFixed(4),
                            style: GoogleFonts.inter(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppConstants.primaryBlue,
                            ),
                          ),
                        ],
                      ),
                    ),
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: "Lon : ",
                            style: GoogleFonts.inter(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppConstants.primaryBlue,
                            ),
                          ),
                          TextSpan(
                            text: gpsState.longitude.toStringAsFixed(4),
                            style: GoogleFonts.inter(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppConstants.primaryBlue,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        ActionCard(
          title: !gpsState.isGpsEnabled
              ? "Disabled"
              : (gpsState.isRunning ? "Stop" : "Start"),
          subtitle: !gpsState.isGpsEnabled
              ? "GPS is Disabled"
              : (gpsState.isRunning
                    ? "GPS System is Running ..."
                    : "GPS System is Stopped"),
          backgroundColor: !gpsState.isGpsEnabled
              ? AppConstants.primaryRed
              : (gpsState.isRunning
                    ? AppConstants.primaryBlue
                    : AppConstants.primaryGreen),
          onTap: () => gpsNotifier.toggleTracking(),
          isRunning: false,
        ),
        const SizedBox(height: 60),
      ],
    );
  }
}
