import 'package:bookly_app/Features/Home/data/Models/Book_model.dart';
import 'package:bookly_app/Features/Home/data/Repos/home_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
part 'feature_books_state.dart';

class FeatureBooksCubit extends Cubit<FeatureBooksState> {
  FeatureBooksCubit(this.homeRepo) : super(FeatureBooksInitial());

  final HomeRepo homeRepo;
  Future<void>  fetchFeaturedBooks()async {
    emit(FeatureBooksLoading());
    var result =await homeRepo.fetchFeaturedBooks();
    result.fold((failure){
      emit(FeatureBooksFailure(failure.errMessage));
    }, (books){
      emit(FeatureBooksSuccess(books));
    });
  }
}
