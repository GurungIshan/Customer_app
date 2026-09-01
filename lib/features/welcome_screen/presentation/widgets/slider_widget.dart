import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:mero_din_app/core/constants/api_constants.dart';
import 'package:mero_din_app/features/welcome_screen/data/models/slider_model.dart';

  class SliderWidget extends StatelessWidget {
    final List<SliderModel> sliders;

    const SliderWidget({required this.sliders, super.key});

    @override
    Widget build(BuildContext context) {
      final activeSliders = sliders.where((slider) => slider.status == 1).toList()
        ..sort((a, b) => a.orderKey.compareTo(b.orderKey));

      if (activeSliders.isEmpty) {
        return const SizedBox();
      }

      return CarouselSlider(
        options: CarouselOptions(
          height: 260,
          autoPlay: true,
          enlargeCenterPage: true,
          viewportFraction: 1.6,
          aspectRatio: 16 / 9,
          autoPlayInterval: const Duration(seconds: 4),
        ),
        items: activeSliders.map((slider) {
          return ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                "${ApiConstants.baseUrl}/${slider.imageUrl}",
                fit: BoxFit.cover,
                width: double.infinity,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;

                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                },
                errorBuilder: (context, error, stackTrace) {
                  print(error);
                  return const Center(
                    child: Icon(Icons.broken_image, size: 50),
                  );
                },
              ));
        }).toList(),
      );
    }
  }
