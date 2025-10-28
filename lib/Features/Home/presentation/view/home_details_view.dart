import 'package:bookly_app/Features/Home/data/Models/Book_model.dart';
import 'package:bookly_app/Features/Home/presentation/manger/Similar%20Books%20Cubit/similar_books_cubit.dart';
import 'package:bookly_app/Features/Home/presentation/view/widgets/home_details_body_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeDetailsView extends StatefulWidget {
  const HomeDetailsView({super.key, required this.bookModel});
final BookModel bookModel;
  @override
  State<HomeDetailsView> createState() => _HomeDetailsViewState();
}

class _HomeDetailsViewState extends State<HomeDetailsView> {
  @override
  void initState() {
    super.initState();
    BlocProvider.of<SimilarBooksCubit>(context).fetchSimilarBooks(category: widget.bookModel.volumeInfo.categories[0]);
  }
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: HomeDetailsBodyView(bookModel: widget.bookModel,),
    );
  }
}



