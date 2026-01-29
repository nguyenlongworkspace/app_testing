import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../../../core/widgets/action_card.dart';
import '../../../advice/presentation/providers/advice_provider.dart';
import '../../../advice/presentation/widgets/advice_card.dart';
import '../../../gps/presentation/widgets/gps_sheet_content.dart';
import '../../../../core/constants/app_constants.dart';

class HomeSheet extends HookConsumerWidget {
  final int selectedIndex;
  final double maxChildSize;

  const HomeSheet({
    super.key,
    required this.selectedIndex,
    this.maxChildSize = 0.9,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DraggableScrollableSheet(
      initialChildSize: 0.4,
      minChildSize: 0.1,
      maxChildSize: maxChildSize,
      snap: true,
      snapSizes: [0.1, 0.4, maxChildSize],
      builder: (context, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(32),
              topRight: Radius.circular(32),
            ),
            boxShadow: [
              BoxShadow(
                color: AppConstants.shadowColor,
                blurRadius: 10,
                spreadRadius: 2,
              ),
            ],
          ),
          child: CustomScrollView(
            controller: scrollController,
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              // Draggable Handle
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    const SizedBox(height: 12),
                    Container(
                      width: 40,
                      height: 5,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE0E0E0),
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                ),
              ),
              // Main Content
              if (selectedIndex == 0)
                _buildAdviceSliver(context, ref)
              else
                const SliverToBoxAdapter(child: GPSSheetContent()),
            ],
          ),
        );
      },
    );
  }

  Widget _buildAdviceSliver(BuildContext context, WidgetRef ref) {
    final adviceState = ref.watch(adviceProvider);

    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          if (index == 0) {
            // Advice Header
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 8,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Advice",
                        style: GoogleFonts.inter(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      const Icon(
                        Icons.info_outline,
                        size: 28,
                        color: Colors.black,
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1, color: Color(0x0A000000)),
              ],
            );
          }

          final adviceIndex = index - 1;

          // Show empty state card if no advices are present
          if (adviceState.advices.isEmpty && adviceIndex == 0) {
            return const AdviceCard(id: 0, advice: "Empty");
          }

          final displayCount = adviceState.advices.isEmpty
              ? 1
              : adviceState.advices.length;

          if (adviceIndex < adviceState.advices.length) {
            final advice = adviceState.advices[adviceIndex];
            return AdviceCard(id: advice.id, advice: advice.advice);
          } else if (adviceIndex == displayCount) {
            return ActionCard(
              title: adviceState.isFetching ? "Stop" : "Click",
              subtitle: adviceState.isFetching
                  ? "Running ... ${adviceState.currentStep}/${AppConstants.adviceFetchCount}"
                  : "Get New Advice",
              backgroundColor: adviceState.isFetching
                  ? AppConstants.primaryBlue
                  : AppConstants.primaryGreen,
              onTap: () => ref.read(adviceProvider.notifier).startFetching(),
              isRunning: adviceState.isFetching,
            );
          }
          // Bottom Spacer
          return const SizedBox(height: 60);
        },
        childCount:
            (adviceState.advices.isEmpty ? 1 : adviceState.advices.length) + 3,
      ),
    );
  }
}
