
import 'package:bloc/bloc.dart';
import 'package:bookly/features/home/data/models/book_model/doc.dart';
import 'package:bookly/features/home/data/repos/home_repo.dart';
import 'package:equatable/equatable.dart';

part 'similar_books_state.dart';

class SimilarBooksCubit extends Cubit<SimilarBooksState> {
  SimilarBooksCubit(this.hpmeRepo) : super(SimilarBooksInitial());

  final HomeRepo hpmeRepo;

  Future<void> fectchSimilarBooks({required String category}) async {
    if (isClosed) return;

    emit(SimilarBooksLoading());

    var result = await hpmeRepo.fetchSimilarBooks(category: category);

    if (isClosed) return;

    result.fold(
      (failure) {
        emit(SimilarBooksFailure(failure.errMessage));
      },
      (books) {
        emit(SimilarBooksSuccess(books));
      },
    );
  }
}
