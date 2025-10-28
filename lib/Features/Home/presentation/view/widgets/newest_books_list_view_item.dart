import 'package:bookly_app/Features/Home/data/Models/Book_model.dart';
import 'package:bookly_app/Features/Home/presentation/view/widgets/custom_list_view_item.dart';
import 'package:bookly_app/core/utils/app_router.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/utils/styles.dart';
import 'book_rating.dart';

class NewestBooksListViewItem extends StatelessWidget{
  const NewestBooksListViewItem({super.key, required this.bookModel});
  final BookModel bookModel;
  @override
  Widget build(BuildContext context) {

    return GestureDetector(
      onTap: (){

        GoRouter.of(context).push(AppRouter.kHomeDetailsView,extra:  bookModel);

      },
      child: Row(
        children: [
          SizedBox(
            height: 130,
            child: CustomListViewItem(imageUrl: bookModel.volumeInfo.imageLinks.thumbnail,),
          ),
          SizedBox(
            width: 30,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width *.5,
                  child: Text(bookModel.volumeInfo.title, style: Styles.textStyle20,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(height: 3,),
                Text(bookModel.volumeInfo.authors[0],style: Styles.textStyle16,),
                SizedBox(
                  height: 3,
                ),
                Row(
                  children: [
                    Text('Free',style: Styles.textStyle20,),
                    Spacer(),
                    BookRating()
                  ],
                )

              ],
            ),
          )
        ],
      ),
    );
  }
}



