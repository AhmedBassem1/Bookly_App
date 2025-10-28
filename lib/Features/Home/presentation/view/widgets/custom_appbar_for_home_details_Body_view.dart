import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CustomAppBarForHomeDetailsBodyView extends StatelessWidget {
  const CustomAppBarForHomeDetailsBodyView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Row(
        children: [
          IconButton(onPressed: (){
            GoRouter.of(context).pop();
          }, icon: Icon(Icons.close_rounded)),
          Spacer(),
          IconButton(onPressed: (){}, icon: Icon(Icons.shopping_cart_outlined))
        ],
      ),
    );
  }
}
