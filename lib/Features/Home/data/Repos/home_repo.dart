import 'package:bookly_app/Features/Home/data/Models/Book_model.dart';
import 'package:bookly_app/core/errors/failure.dart';
import 'package:dartz/dartz.dart';

abstract class HomeRepo{
 Future<Either<Failures,List<BookModel>>> fetchNewestBooks();
 Future<Either<Failures,List<BookModel>>> fetchFeaturedBooks();
 Future<Either<Failures,List<BookModel>>> fetchSimilarBooks({required String category});


}