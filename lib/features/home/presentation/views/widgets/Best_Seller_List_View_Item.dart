
import 'package:bookly/constants.dart';
import 'package:bookly/core/utils/app_router.dart';
import 'package:bookly/core/utils/styles.dart';
import 'package:bookly/features/home/data/models/book_model/doc.dart';
import 'package:bookly/features/home/presentation/views/widgets/Book_Rating.dart';
import 'package:bookly/features/home/presentation/views/widgets/Custom_List_View_Item.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class BookListViewItem extends StatelessWidget {
  const BookListViewItem({super.key, required this.bookModel});

  final Doc bookModel;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
     onTap: () {
  GoRouter.of(context).push(
    AppRouter.kBookDetailsView,
    extra: bookModel,
  );
},
      child: SizedBox(
        height: 160,
        child: Row(
          children: [
            CustomBookImage(
              imageUrl:
                  'https://covers.openlibrary.org/b/id/${bookModel.coverI}-L.jpg',
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    bookModel.title ?? 'Unknown Title',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Styles.textSyle20.copyWith(
                      fontFamily: kGtSectraFine,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    bookModel.authorName?.first ?? 'Unknown Author',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Styles.textSyle14,
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      Expanded(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerLeft,
                          child: Text(
                            bookModel.firstPublishYear?.toString() ??
                                'Unknown Year',
                            style: Styles.textSyle20.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 5),
                       Flexible(
  child: BookRating(
    rating: bookModel.ratingsAverage ?? 0,
    count: bookModel.ratingsCount ?? 0,
  ),
),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
