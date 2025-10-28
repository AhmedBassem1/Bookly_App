import 'package:bookly_app/Features/Home/data/Models/Book_model.dart';
import 'package:bookly_app/Features/Home/presentation/view/widgets/custom_button_books_action.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class BooksAction extends StatelessWidget {
  const BooksAction({super.key, required this.bookModel});
  final BookModel bookModel;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: CustomButtonBooksAction(
                textColor: Colors.black,
                backgroundColor: Colors.white,
                text: r'19.99$',
                borderRadius: BorderRadius.only(topLeft: Radius.circular(16),bottomLeft: Radius.circular(16))
            ),
          ),
          Expanded(
            child: CustomButtonBooksAction(

              onPressed: ()async{
                Uri url = Uri.parse(bookModel.volumeInfo.previewLink);
                if (await canLaunchUrl(url)) {
                  await launchUrl(url, mode: LaunchMode.externalApplication);
                } else {
                  if (kDebugMode) {
                    print('Could not launch $url');
                  }
                }
              },
                textColor: Colors.white,
                backgroundColor: Color(0xffEF8262),
                text: 'Free Preview',
                borderRadius: BorderRadius.only(topRight: Radius.circular(16),bottomRight: Radius.circular(16))
            ),
          ),

        ],
      ),
    );
  }
}
