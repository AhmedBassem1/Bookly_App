import 'package:bookly_app/Features/Home/data/Models/Book_model.dart';
import 'package:bookly_app/Features/Home/data/Repos/home_repo.dart';
import 'package:bookly_app/core/errors/failure.dart';
import 'package:bookly_app/core/utils/api_service.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class HomeRepoImpl implements HomeRepo{
  final ApiService apiService;

  HomeRepoImpl(this.apiService);
  @override
  Future<Either<Failures, List<BookModel>>> fetchNewestBooks() async{
   try{
     var data = await apiService.get(endPoint:
     'volumes?q=subject:programming&Filtering=free-ebooks&sorting=newest');
     List<BookModel> books =[];
     for(var item in data['items']){
       books.add(BookModel.fromJson(item));
     }
     return right(books);
   }catch(e){
    if(e is DioException){
      return left(ServerFailure.fromDioError(e));
    }
    return left(ServerFailure(e.toString()));
   }
  }

  @override
  Future<Either<Failures, List<BookModel>>> fetchFeaturedBooks() async{
    try{
      var data = await apiService.get(endPoint:
      'volumes?q=subject:programming&Filtering=free-ebooks');
      List<BookModel> books =[];
      for(var item in data['items']){
        books.add(BookModel.fromJson(item));
      }
      return right(books);
    }catch(e){
      if(e is DioException){
        return left(ServerFailure.fromDioError(e));
      }
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failures, List<BookModel>>> fetchSimilarBooks({required String category}) async {
    try{
      var data = await apiService.get(endPoint:
      'volumes?q=subject:programming&Filtering=free-ebooks&sorting=relevance');
      List<BookModel> books =[];
      for(var item in data['items']){
        books.add(BookModel.fromJson(item));
      }
      return right(books);
    }catch(e){
      if(e is DioException){
        return left(ServerFailure.fromDioError(e));
      }
      return left(ServerFailure(e.toString()));
    }
  }
}