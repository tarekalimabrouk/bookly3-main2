
import 'package:bookly/features/home/data/models/book_model/doc.dart';
import 'package:bookly/features/home/presentation/views/widgets/Book_Details_Section.dart';
import 'package:bookly/features/home/presentation/views/widgets/Custom_Book_Detils_AppBar.dart';
import 'package:bookly/features/home/presentation/views/widgets/Similar_Books_Section.dart';
import 'package:flutter/material.dart';

class BookDetilsViewBody extends StatelessWidget {
  const BookDetilsViewBody({
    super.key,
    required this.book,
  });

  final Doc book;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 30,
              vertical: 25,
            ),
            child: Column(
              children: [
                const CustomBookDetilsAppBar(),
                BookDetailsSection(book: book),
                const Expanded(
                  child: SizedBox(height: 50),
                ),
                const SimilarBooksSection(),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
