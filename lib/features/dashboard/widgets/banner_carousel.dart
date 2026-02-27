import 'dart:async';
import 'package:flutter/material.dart';

class BannerCarousel extends StatefulWidget {
  final Future<List<dynamic>> bannerFuture;

  const BannerCarousel({super.key, required this.bannerFuture});

  @override
  State<BannerCarousel> createState() => _BannerCarouselState();
}

class _BannerCarouselState extends State<BannerCarousel> {
  late PageController _controller;
  Timer? _timer;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _controller = PageController();
  }

  void _startAutoScroll(int itemCount) {
    _timer?.cancel();

    _timer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!_controller.hasClients) return;

      _currentPage = (_currentPage + 1) % itemCount;

      _controller.animateToPage(
        _currentPage,
        duration: const Duration(milliseconds: 1500),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<dynamic>>(
      future: widget.bannerFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const SizedBox(
            height: 160,
            child: Center(child: CircularProgressIndicator()),
          );
        }

        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const SizedBox(
            height: 160,
            child: Center(child: Text('No banners available')),
          );
        }

        final banners = snapshot.data!;
        _startAutoScroll(banners.length);

        return LayoutBuilder(
          builder: (context, constraints) {
            /// 🔹 Decide how many banners visible
            int visibleCount = 1;
            if (constraints.maxWidth > 900) {
              visibleCount = 3;
            } else if (constraints.maxWidth > 600) {
              visibleCount = 2;
            }

            final viewportFraction = 1 / visibleCount;

            _controller = PageController(viewportFraction: viewportFraction);

            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: 1100, // 🔒 prevents infinite stretch
                ),
                child: SizedBox(
                  height: 160,
                  child: PageView.builder(
                    controller: _controller,
                    itemCount: banners.length,
                    itemBuilder: (context, index) {
                      final banner = banners[index];

                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 2),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(18),
                          child: Image.network(
                            banner['image_data'],
                            fit: BoxFit.fitWidth,
                            errorBuilder: (_, __, ___) => const Center(
                              child: Icon(Icons.broken_image, size: 40),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
