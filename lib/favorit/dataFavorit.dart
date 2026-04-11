import 'package:flutter/material.dart';
import 'package:server_coba/favorit/listfavorite.dart';
import 'package:server_coba/shared/widgets/app_network_image.dart';
import 'package:server_coba/utils/global.color.dart';

// ignore: must_be_immutable
class DetailFavorit extends StatefulWidget {
  DetailFavorit(this.data, {super.key});
  Favorit data;

  @override
  State<DetailFavorit> createState() => _DetailFavoritState();
}

class _DetailFavoritState extends State<DetailFavorit> {
  @override
  Widget build(BuildContext context) {
    return Material(
      child: InkWell(
        onTap: () {},
        child: Container(
          width: double.infinity,
          margin: const EdgeInsets.only(bottom: 20),
          padding: const EdgeInsets.all(12),
          height: 112,
          decoration: BoxDecoration(
            color: GlobalColors.button,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              Flexible(
                flex: 3,
                child: AppNetworkImage(
                  imageUrl: widget.data.urlImage,
                  height: 100,
                  fit: BoxFit.cover,
                  borderRadius: BorderRadius.circular(8.0),
                  fallbackAsset: 'images/LOGO.png',
                ),
              ),
              const SizedBox(width: 10),
              Flexible(
                flex: 5,
                child: Column(
                  children: [
                    Text(
                      widget.data.title!,
                      style: TextStyle(
                        color: GlobalColors.background,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.data.penulis!,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: GlobalColors.splashscreen),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
