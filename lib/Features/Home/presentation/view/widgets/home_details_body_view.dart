
import 'package:bookly_app/Features/Home/data/Models/Book_model.dart';
import 'package:bookly_app/Features/Home/presentation/view/widgets/book_details_section.dart';
import 'package:bookly_app/Features/Home/presentation/view/widgets/custom_appbar_for_home_details_Body_view.dart';
import 'package:bookly_app/Features/Home/presentation/view/widgets/similar_books_section.dart';

import 'package:flutter/material.dart';

class HomeDetailsBodyView extends StatelessWidget {
  const HomeDetailsBodyView({super.key, required this.bookModel});
final BookModel bookModel;
  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              children: [
                const CustomAppBarForHomeDetailsBodyView(),
                BookDetailsSection(bookModel: bookModel,),
                Expanded(
                  child: SizedBox(
                    height: 37,
                  ),
                ),
                SimilarBooksSection(),
                SizedBox(
                  height: 40,
                )
              ],
            ),
          ),
        )
      ],
    );
  }
}







