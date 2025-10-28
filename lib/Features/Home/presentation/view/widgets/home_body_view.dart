import 'package:flutter/material.dart';

import '../../../../../core/utils/styles.dart';
import 'newest_books_list_view.dart';
import 'custom_app_bar.dart';
import 'feature_books_list_view.dart';

class HomeBodyView extends StatelessWidget {
  const HomeBodyView({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30,vertical: 22),
                child: const CustomAppBar(),
              ),
              const FeatureBooksListView(),
              const SizedBox(height: 32,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Text('Newest Books',style: Styles.textStyle20,),
              ),
              const SizedBox(height: 20,),

            ],

          ),
        ),
        SliverFillRemaining(
          child:Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30,),
            child: NewestBooksListView(),
          ),
        )
      ],
    );
  }
}







