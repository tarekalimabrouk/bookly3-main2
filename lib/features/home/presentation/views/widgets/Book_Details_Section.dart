
import 'package:bookly/core/utils/styles.dart';
import 'package:bookly/features/home/data/models/book_model/doc.dart';
import 'package:bookly/features/home/presentation/views/widgets/Book_Rating.dart';
import 'package:bookly/features/home/presentation/views/widgets/Books_Action.dart';
import 'package:bookly/features/home/presentation/views/widgets/Custom_List_View_Item.dart'
    show CustomBookImage;
import 'package:flutter/material.dart';

class BookDetailsSection extends StatelessWidget {
  const BookDetailsSection({
    super.key,
    required this.book,
  });

  final Doc book;

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: width * .17),
          child: book.coverI != null
              ? CustomBookImage(
                  imageUrl:
                      'https://covers.openlibrary.org/b/id/${book.coverI}-L.jpg',
                )
              : Container(
                  height: 200,
                  width: 130,
                  decoration: BoxDecoration(
                    color: const Color(0xff27213A),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.menu_book_rounded,
                        size: 65,
                        color: Colors.white70,
                      ),
                      const SizedBox(height: 15),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Text(
                          book.title ?? 'Unknown Title',
                          textAlign: TextAlign.center,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
        ),
        const SizedBox(height: 43),
        Text(
          book.title ?? 'Unknown Title',
          textAlign: TextAlign.center,
          style: Styles.textSyle30.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 6),
        Opacity(
          opacity: .7,
          child: Text(
            book.authorName?.first ?? 'Unknown Author',
            style: Styles.textSyle18.copyWith(
              fontWeight: FontWeight.w500,
              fontStyle: FontStyle.italic,
            ),
          ),
        ),
        const SizedBox(height: 18),
        BookRating(
          mainAxisAlignment: MainAxisAlignment.center,
          rating: book.ratingsAverage ?? 0,
          count: book.ratingsCount ?? 0,
        ),
        const SizedBox(height: 37),
        BookAction(bookModel: book),
      ],
    );
  }
}
