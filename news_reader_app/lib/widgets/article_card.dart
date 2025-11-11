
import 'package:flutter/material.dart';
import '../models/article.dart';

// Displays a single news article in a card format.
class ArticleCard extends StatelessWidget {
  final Article article;

  const ArticleCard({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(10.0),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Display the article's thumbnail image.
            if (article.urlToImage.isNotEmpty)
              Image.network(article.urlToImage),
            const SizedBox(height: 8.0),
            // Display the article's title.
            Text(
              article.title,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8.0),
            // Display the article's description.
            Text(
              article.description,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
