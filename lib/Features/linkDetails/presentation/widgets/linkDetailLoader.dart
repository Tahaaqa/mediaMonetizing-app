import 'package:flutter/material.dart';
import 'package:flutter_skeleton_ui/flutter_skeleton_ui.dart';

class LinkDetailsLoader extends StatefulWidget {
  const LinkDetailsLoader({super.key});

  @override
  State<LinkDetailsLoader> createState() => _LinkDetailsLoaderState();
}

class _LinkDetailsLoaderState extends State<LinkDetailsLoader> {
  final PageController _pageController = PageController(viewportFraction: 0.8);

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final carouselHeight = screenWidth - 150;

    return SingleChildScrollView(
        clipBehavior: Clip.none,
        physics: const AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics()),
      child:  Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 3D Carousel Skeleton
            SizedBox(
              height: carouselHeight,
              child: PageView.builder(
                controller: _pageController,
                padEnds: false,
                itemCount: 3,
                itemBuilder: (context, index) {
                  return AnimatedBuilder(
                    animation: _pageController,
                    builder: (context, child) {
                      double value = 1.0;
                      if (_pageController.position.haveDimensions) {
                        value = _pageController.page! - index;
                        value = (1 - (value.abs() * 0.3)).clamp(0.0, 1.0);
                      }
                      return Center(
                        child: SizedBox(
                          height: Curves.easeOut.transform(value) * carouselHeight,
                          width: Curves.easeOut.transform(value) * (screenWidth - 50),
                          child: child,
                        ),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 16),
                      child: SkeletonAvatar(
                        style: SkeletonAvatarStyle(
                          width: double.infinity,
                          height: double.infinity,
                          borderRadius: const BorderRadius.all(Radius.circular(16)),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),

            const SizedBox(height: 40),

            // Title Skeleton
            SkeletonLine(
              style: SkeletonLineStyle(
                height: 24,
                width: screenWidth * 0.7,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            const SizedBox(height: 24),

            // Stats Card Skeleton
            SkeletonAvatar(
              style: SkeletonAvatarStyle(
                width: double.infinity,
                height: 100,
                borderRadius: const BorderRadius.all(Radius.circular(12)),
              ),
            ),
            const SizedBox(height: 20),

            // Description Skeletons
            SkeletonParagraph(
              style: SkeletonParagraphStyle(
                lines: 2,
                spacing: 8,
                lineStyle: SkeletonLineStyle(
                  height: 12,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Action Button Skeleton
            SkeletonAvatar(
              style: SkeletonAvatarStyle(
                width: double.infinity,
                height: 50,
                borderRadius: const BorderRadius.all(Radius.circular(25)),
              ),
            ),
            const SizedBox(height: 20),

            // Bottom Card Skeleton
            SkeletonAvatar(
              style: SkeletonAvatarStyle(
                width: double.infinity,
                height: 80,
                borderRadius: const BorderRadius.all(Radius.circular(12)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}