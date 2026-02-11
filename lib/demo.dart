import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid/custom_staggered_grid/custom_staggered_grid.dart';
import 'package:flutter_staggered_grid/custom_staggered_grid/staggered_tile.dart';

class StaggeredDemoScreen extends StatelessWidget {
  const StaggeredDemoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Custom Staggered Grid")),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: CustomStaggeredGrid(
          crossAxisCount: _getCrossAxisCount(context),
          tiles: List.generate(
            6,
                (index) => StaggeredTileModel(
              crossAxisCellCount: 1,
              mainAxisExtent: index.isEven ? 180 : 240,
              child: _productCard(index),
            ),
          ),
        ),
      ),
    );
  }

  int _getCrossAxisCount(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    if (width > 1000) return 4; // PC
    if (width > 600) return 3;  // Tablet
    return 2;                   // Mobile
  }

  Widget _productCard(int index) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.blue.shade100,
      ),
      child: Column(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(16),
                ),
              ),
              child: const Center(
                child: Icon(Icons.image, color: Colors.white, size: 40),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              "Product $index",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          )
        ],
      ),
    );
  }
}
