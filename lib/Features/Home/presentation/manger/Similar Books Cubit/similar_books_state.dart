part of 'similar_books_cubit.dart';

@immutable
sealed class SimilarBooksState {}

final class SimilarBooksInitial extends SimilarBooksState {}
final class SimilarBooksLoading extends SimilarBooksState {}
final class SimilarBooksFailure extends SimilarBooksState {
  final String errMessage;
  SimilarBooksFailure({required this.errMessage});
}
final class SimilarBookSuccess extends SimilarBooksState {
  List<BookModel> books;
  SimilarBookSuccess(this.books);
}


