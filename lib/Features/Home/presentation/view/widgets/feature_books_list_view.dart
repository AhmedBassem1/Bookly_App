import 'package:bookly_app/Features/Home/presentation/manger/Feature%20books%20cubit/feature_books_cubit.dart';
import 'package:bookly_app/core/utils/app_router.dart';
import 'package:bookly_app/core/widgets/custom_error_widget.dart';
import 'package:bookly_app/core/widgets/custom_loading_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'custom_list_view_item.dart';

class FeatureBooksListView extends StatelessWidget {
  const FeatureBooksListView({super.key});


  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FeatureBooksCubit, FeatureBooksState>(
      builder: (context, state){
        if(state is FeatureBooksSuccess){
          return SizedBox(
            height: MediaQuery
                .of(context)
                .size
                .height * .3,
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
                scrollDirection: Axis.horizontal,
                itemCount: state.books.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding:  EdgeInsets.symmetric(horizontal: 16),
                    child: GestureDetector(

                        onTap: (){
                          GoRouter.of(context).push(AppRouter.kHomeDetailsView,extra:  state.books[index]);

                        },
                        child: CustomListViewItem(imageUrl: state.books[index].volumeInfo.imageLinks.thumbnail,)),
                  );
                }),
          );
        }else if(state is FeatureBooksFailure){
          return CustomErrorWidget(errMessage: state.errMessage,);
        }else{
          return CustomLoadingIndicator();
        }
      },
    );
  }
}
