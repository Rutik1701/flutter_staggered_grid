import 'package:flutter/material.dart';
import 'staggered_tile.dart';

class CustomStaggeredGrid extends StatelessWidget {
  final int crossAxisCount;
  final double crossAxisSpacing;
  final double mainAxisSpacing;
  final List<StaggeredTileModel> tiles;

  const CustomStaggeredGrid({
    super.key,
    required this.crossAxisCount,
    required this.tiles,
    this.crossAxisSpacing = 8,
    this.mainAxisSpacing = 8,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        double totalWidth = constraints.maxWidth;
        double cellWidth =
            (totalWidth - (crossAxisSpacing * (crossAxisCount - 1))) /
                crossAxisCount;

        List<Widget> positionedTiles = [];

        double currentX = 0;
        double currentY = 0;
        int currentColumn = 0;

        for (var tile in tiles) {
          double width =
              (cellWidth * tile.crossAxisCellCount) +
                  (crossAxisSpacing * (tile.crossAxisCellCount - 1));

          positionedTiles.add(
            Positioned(
              left: currentX,
              top: currentY,
              width: width,
              height: tile.mainAxisExtent,
              child: tile.child,
            ),
          );

          currentColumn += tile.crossAxisCellCount;

          if (currentColumn >= crossAxisCount) {
            currentColumn = 0;
            currentX = 0;
            currentY += tile.mainAxisExtent + mainAxisSpacing;
          } else {
            currentX += width + crossAxisSpacing;
          }
        }

        return SizedBox(
          height: currentY + 200,
          child: Stack(children: positionedTiles),
        );
      },
    );
  }
}
