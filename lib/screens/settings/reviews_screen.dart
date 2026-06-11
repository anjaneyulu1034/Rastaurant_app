import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/common_widgets.dart';
import '../../data/demo_data.dart';

class ReviewsScreen extends StatelessWidget {
  const ReviewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const avgRating = 4.5;
    const totalReviews = 284;

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            const ScreenBackHeader(title: 'Customer Reviews'),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 14),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.goldTint,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.primary.withValues(alpha: 0.4)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('$avgRating', style: TextStyle(fontSize: 48, fontWeight: FontWeight.w900, color: AppColors.primary)),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: List.generate(5, (i) => Icon(Icons.star, size: 18, color: i < 4 ? AppColors.primary : AppColors.muted))),
                      Text('$totalReviews reviews', style: const TextStyle(color: AppColors.sub)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(14),
                itemCount: demoReviews.length,
                itemBuilder: (context, i) {
                  final r = demoReviews[i];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.card,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(r.name, style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.text)),
                            Text(r.date, style: const TextStyle(fontSize: 11, color: AppColors.sub)),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: List.generate(5, (j) => Icon(
                                Icons.star,
                                size: 14,
                                color: j < r.rating.floor() ? AppColors.primary : AppColors.muted,
                              )),
                        ),
                        const SizedBox(height: 8),
                        Text(r.comment, style: const TextStyle(color: AppColors.textSub, height: 1.4)),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
