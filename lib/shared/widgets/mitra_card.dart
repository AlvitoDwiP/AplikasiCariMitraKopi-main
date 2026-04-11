import 'package:flutter/material.dart';

class MitraCard extends StatelessWidget {
  const MitraCard({
    super.key,
    required this.imageUrl,
    required this.name,
    required this.address,
    required this.openHours,
    required this.product,
    required this.onTap,
    this.trailing,
  });

  final String imageUrl;
  final String name;
  final String address;
  final String openHours;
  final String product;
  final VoidCallback onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 2.0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: Container(
                color: Colors.grey[300],
                width: 120,
                height: 120,
                child: const Center(
                  child: Icon(Icons.image, size: 40),
                ),
              ),
            ),
            const SizedBox(width: 8.0),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16.0,
                    ),
                  ),
                  const SizedBox(height: 4.0),
                  _MitraInfoRow(
                    icon: Icons.location_on,
                    text: address,
                    maxLines: 2,
                  ),
                  const SizedBox(height: 4.0),
                  _MitraInfoRow(icon: Icons.access_time, text: openHours),
                  const SizedBox(height: 4.0),
                  _MitraInfoRow(icon: Icons.coffee_maker, text: product),
                ],
              ),
            ),
            ?trailing,
          ],
        ),
      ),
    );
  }
}

class _MitraInfoRow extends StatelessWidget {
  const _MitraInfoRow({
    required this.icon,
    required this.text,
    this.maxLines = 1,
  });

  final IconData icon;
  final String text;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 14.0),
        const SizedBox(width: 2.0),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(fontSize: 14.0),
            overflow: TextOverflow.ellipsis,
            maxLines: maxLines,
          ),
        ),
      ],
    );
  }
}
