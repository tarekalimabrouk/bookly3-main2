
import 'package:bookly/Features/home/presentation/views/widgets/custom_book_item.dart';
import 'package:bookly/features/home/data/models/book_model/doc.dart';
import 'package:bookly/features/home/presentation/manger/similar_books_cubit/similar_books_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BookDetilsView extends StatefulWidget {
  const BookDetilsView({
    super.key,
    required this.book,
  });

  final Doc book;

  @override
  State<BookDetilsView> createState() => _BookDetilsViewState();
}

class _BookDetilsViewState extends State<BookDetilsView> {
  @override
  void initState() {
    super.initState();

    BlocProvider.of<SimilarBooksCubit>(context).fectchSimilarBooks(
      category: widget.book.subject?.first ?? 'programming',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BookDetilsViewBody(
          book: widget.book,
        ),
      ),
    );
  }
}
