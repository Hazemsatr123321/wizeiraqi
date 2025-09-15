import 'package:flutter/material.dart';
import 'package:tahalf_albadil_app/models/news_model.dart';

class NewsDetailsScreen extends StatelessWidget {
  final NewsArticle article;

  const NewsDetailsScreen({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(article.title, style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.network(article.imageUrl),
              const SizedBox(height: 20),
              Text(
                article.title,
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, fontFamily: 'Cairo'),
                textAlign: TextAlign.right,
              ),
              const SizedBox(height: 10),
              Text(
                article.date,
                style: TextStyle(fontSize: 14, color: Colors.grey, fontFamily: 'Cairo'),
                textAlign: TextAlign.right,
              ),
              const SizedBox(height: 20),
              Text(
                article.content,
                style: TextStyle(fontSize: 16, fontFamily: 'Cairo'),
                textAlign: TextAlign.right,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
