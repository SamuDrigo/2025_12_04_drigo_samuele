import 'package:flutter/material.dart';
import 'package:_24_12_04_drigo_samuele/review.dart';
import 'package:_24_12_04_drigo_samuele/editReview.dart';

class DetailReviewScreen extends StatelessWidget {
  final Review review;

  const DetailReviewScreen({super.key, required this.review});

  @override
  Widget build(context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("${review.title} - Valutazione: ${review.vote}/5"),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () async {
              final updated = await Navigator.push<Review?>(
                context,
                MaterialPageRoute(
                  builder: (_) => EditReviewScreen(review: review),
                ),
              );

              if (updated != null) {
                Navigator.pop(context, updated);
              }
            },
          ),
        ],
      ),
    );
  }
}
