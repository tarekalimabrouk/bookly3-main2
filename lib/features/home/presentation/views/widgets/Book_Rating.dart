
import 'package:bookly/core/utils/styles.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class BookRating extends StatelessWidget {
  const BookRating({
    super.key,
    this.mainAxisAlignment = MainAxisAlignment.start,
    required this.rating,
    required this.count,
  });

  final MainAxisAlignment mainAxisAlignment;
  final double rating;
  final int count;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.centerRight,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: mainAxisAlignment,
        children: [
          const FaIcon(
            FontAwesomeIcons.solidStar,
            color: Color(0xffFFDD4F),
            size: 14,
          ),
          const SizedBox(width: 6),
          Text(
            rating.toStringAsFixed(1),
            style: Styles.textSyle16,
          ),
          const SizedBox(width: 3),
          Opacity(
            opacity: .5,
            child: Text(
              '($count)',
              style: Styles.textSyle14.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
