import 'package:flutter/material.dart';

class StaggeredTileModel {
  final Widget child;
  final int crossAxisCellCount;
  final double mainAxisExtent;

  const StaggeredTileModel({
    required this.child,
    this.crossAxisCellCount = 1,
    required this.mainAxisExtent,
  });
}
