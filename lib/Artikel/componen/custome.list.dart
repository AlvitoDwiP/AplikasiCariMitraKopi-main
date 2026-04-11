import 'package:flutter/material.dart';
import 'package:server_coba/Artikel/Page/halaman.detail.artikel.dart';
import 'package:server_coba/Artikel/model/articel.model.dart';
import 'package:server_coba/shared/widgets/app_network_image.dart';

Widget customListTitle(ArticleModel artikel, BuildContext context) {
  return InkWell(
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => ArticlePage(article: artikel)),
      );
    }, // Ganti dengan widget anak yang sesuai

    child: Container(
      margin: const EdgeInsets.all(12.0),
      padding: const EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.0),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 3.0)],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppNetworkImage(
            imageUrl: artikel.urlToImage,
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
              artikel.source.name!,
              style: const TextStyle(color: Colors.white),
            ),
          ),
          const SizedBox(height: 8.0),
          Text(
            artikel.title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16.0),
          ),
        ],
      ),
    ),
  );
}
