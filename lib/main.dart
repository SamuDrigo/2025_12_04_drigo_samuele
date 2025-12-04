import "package:_24_12_04_drigo_samuele/review.dart";
import "package:flutter/material.dart";
import 'package:_24_12_04_drigo_samuele/editReview.dart';
import 'package:_24_12_04_drigo_samuele/detailReview.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "MyFork",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.yellow),
      ),
      home: const ReviewListScreen(
        title: "MyFork Reviews",
      ),
    );
  }
}

class ReviewListScreen extends StatefulWidget {
  const ReviewListScreen({super.key, required this.title});

  final String title;

  @override
  State<ReviewListScreen> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<ReviewListScreen> {
  final List<Review> reviews = [
    Review(title: "Bellissimo", description: "a", vote: 5),
    Review(title: "Ok", description: "b", vote: 3),
    Review(title: "Brutto", description: "c", vote: 1),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: ListView.builder(
        itemCount: reviews.length,
        itemBuilder: (context, index) {
          final review = reviews[index];
          return ListTile(
            title: Text(review.title),
            subtitle: Text(review.description ?? ''),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(
                5,
                (i) => Icon(
                  i < review.vote ? Icons.star : Icons.star_border,
                  color: Colors.amber,
                ),
              ),
            ),
            onTap: () async {
              final updated = await Navigator.push<Review?>(
                context,
                MaterialPageRoute(
                  builder: (_) => DetailReviewScreen(review: review),
                ),
              );

              if (updated != null) {
                setState(() {
                  reviews[index] = updated;
                });
              }
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final newReview = Review(title: "", description: "", vote: 1);
          final result = await Navigator.push<Review?>(
            context,
            MaterialPageRoute(
              builder: (_) => EditReviewScreen(review: newReview),
            ),
          );

          if (result != null) {
            setState(() {
              reviews.add(result);
            });
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
