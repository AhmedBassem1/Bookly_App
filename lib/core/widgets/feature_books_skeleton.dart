import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HorizontalSkeleton extends StatelessWidget {
  final int itemCount;
  final double height;
  final double aspectRatio;
  final double borderRadius;
  final double spacing;

  const HorizontalSkeleton({
    super.key,
    this.itemCount = 7,        // default value
    this.height = 200,         // default value
    this.aspectRatio = 2.7 / 4,
    this.borderRadius = 16,
    this.spacing = 16,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: itemCount,
        separatorBuilder: (context, index) => SizedBox(width: spacing),
        itemBuilder: (context, index) {
          return AspectRatio(
            aspectRatio: aspectRatio,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(borderRadius),
              ),
            ),
          );
        },
      ),
    );
  }
}
