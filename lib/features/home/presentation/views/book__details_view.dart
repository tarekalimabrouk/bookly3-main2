
import 'package:bookly/Features/home/presentation/views/widgets/custom_book_item.dart';
import 'package:bookly/core/widgets/custom_butom.dart';
import 'package:bookly/features/home/data/models/book_model/doc.dart';
import 'package:flutter/material.dart';

class BookDetilsView extends StatelessWidget {
  const BookDetilsView({
    super.key,
    required this.book,
  });

  final Doc book;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BookDetilsViewBody(
          book: book,
        ),
      ),
    );
  }
}
