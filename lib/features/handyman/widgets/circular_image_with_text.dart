import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BorderedImageWithText extends StatelessWidget {
  final ImageProvider image;
  final String text;
  final double size;
  final double borderWidth;
  final Color borderColor;
  final double borderRadius;

  const BorderedImageWithText({
    super.key,
    required this.image,
    required this.text,
    this.size = 220,
    this.borderWidth = 0,
    this.borderColor = Colors.white,
    this.borderRadius = 24, // <-- not fully circular, softer rounded look
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: size,
      decoration: BoxDecoration(
        border: Border.all(color: borderColor, width: borderWidth),
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Image inside rounded border
            Image(
              image: image,
              fit: BoxFit.cover,
            ),

            // Gradient overlay for text readability
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                height: size * 0.3,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black38,
                      Colors.black54,
                    ],
                  ),
                ),
              ),
            ),

            // Bottom-left text
            Positioned(
              left: 26,
              bottom: 12,
               child:  Text(
                  text,
                  style: GoogleFonts.roboto(
                    fontSize: 16,
                    fontWeight: FontWeight.w300,
                    color: Color(0xFFFBF9FF),
                  ),
                )

            ),
          ],
        ),
      ),
    );
  }
}
