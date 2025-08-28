import 'package:flutter/material.dart';

class ImageTextTile extends StatelessWidget {
  final ImageProvider image;
  final String title;
  final String subtitle;
  final double imageSize;

  const ImageTextTile({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,
    this.imageSize = 150,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),

      child: Row(
        children: [
          // Image
          ClipRRect(
            borderRadius: BorderRadius.circular(1),
            child: Image(
              image: image,
              width: imageSize,
              height: imageSize,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),

          // Title + Subtitle
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.grey[700],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
