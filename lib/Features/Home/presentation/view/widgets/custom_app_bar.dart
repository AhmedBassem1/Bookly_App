import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return  Row(
      children: [
        Image.asset('assets/Logo.png',height: 48,width: 96,),
        Spacer(),
        IconButton(onPressed: (){}, icon: Icon(Icons.search_rounded))
      ],
    );
  }
}
