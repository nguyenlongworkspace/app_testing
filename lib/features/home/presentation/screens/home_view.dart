import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../widgets/home_sheet.dart';

class HomeView extends HookConsumerWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = useState(0);
    final mediaQuery = MediaQuery.of(context);
    final screenHeight = mediaQuery.size.height;
    final screenWidth = mediaQuery.size.width;

    // Standard calculation for maxChildSize to subtract exactly the top safe area
    final heightWithoutSafe = screenHeight - mediaQuery.viewPadding.top;
    final maxSheetSize = heightWithoutSafe / screenHeight;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Background Floor Plan
          Positioned.fill(
            child: InteractiveViewer(
              maxScale: 10.0,
              minScale: 0.1, // Allow zooming out to see full height
              constrained: false, // Child can be larger than viewer
              boundaryMargin: const EdgeInsets.all(double.infinity),
              child: Image.asset(
                'assets/images/home_img.png',
                width: screenWidth,
                fit: BoxFit.fitWidth,
                alignment: Alignment.topCenter,
              ),
            ),
          ),

          // Bottom Sheet with Content
          HomeSheet(
            selectedIndex: selectedIndex.value,
            maxChildSize: maxSheetSize,
          ),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: Color(0xFFEEEEEE), width: 1)),
        ),
        child: BottomNavigationBar(
          currentIndex: selectedIndex.value,
          onTap: (index) => selectedIndex.value = index,
          backgroundColor: Colors.white,
          selectedItemColor: Colors.black,
          unselectedItemColor: Colors.grey,
          type: BottomNavigationBarType.fixed,
          items: [
            BottomNavigationBarItem(
              icon: Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: SvgPicture.asset(
                  selectedIndex.value == 0
                      ? 'assets/images/home-fill.svg'
                      : 'assets/images/home-line.svg',
                  width: 24,
                  height: 24,
                ),
              ),
              label: 'Advice',
            ),
            BottomNavigationBarItem(
              icon: Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: SvgPicture.asset(
                  selectedIndex.value == 1
                      ? 'assets/images/3d-fill.svg'
                      : 'assets/images/3d-line.svg',
                  width: 24,
                  height: 24,
                ),
              ),
              label: 'GPS',
            ),
          ],
        ),
      ),
    );
  }
}
