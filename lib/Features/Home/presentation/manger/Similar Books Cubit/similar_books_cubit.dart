import 'package:bloc/bloc.dart';
import 'package:bookly_app/Features/Home/data/Models/Book_model.dart';
import 'package:bookly_app/Features/Home/data/Repos/home_repo.dart';
import 'package:meta/meta.dart';

part 'similar_books_state.dart';

class SimilarBooksCubit extends Cubit<SimilarBooksState> {
  SimilarBooksCubit(this.homeRepo) : super(SimilarBooksInitial());

  final HomeRepo homeRepo;
  Future<void> fetchSimilarBooks({required String category})async {
    emit(SimilarBooksLoading());
    var result =await homeRepo.fetchSimilarBooks(category: category);
    result.fold((failure){
      emit(SimilarBooksFailure(errMessage: failure.errMessage));
    }, (books){
      emit(SimilarBookSuccess(books));
    });
  }
}
