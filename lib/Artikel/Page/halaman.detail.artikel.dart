//Now let's create the article details page

import 'package:flutter/material.dart';
import 'package:server_coba/Artikel/model/articel.model.dart';
import 'package:server_coba/shared/widgets/app_network_image.dart';

class ArticlePage extends StatelessWidget {
  final ArticleModel article;

  const ArticlePage({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(article.title)),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppNetworkImage(
              imageUrl: article.urlToImage,
              height: 200.0,
              width: double.infinity,
              fit: BoxFit.cover,
              borderRadius: BorderRadius.circular(12.0),
              fallbackAsset: 'images/LOGO.png',
            ),
            const SizedBox(height: 8.0),
            Container(
              padding: const EdgeInsets.all(6.0),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(30.0),
              ),
              child: Text(
                article.source.name!,
                style: const TextStyle(color: Colors.white),
              ),
            ),
            const SizedBox(height: 8.0),
            Text(
              article.description,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16.0,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
