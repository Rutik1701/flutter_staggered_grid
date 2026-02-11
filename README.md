# Custom Staggered Grid (Flutter)

A lightweight and dependency-free Flutter Staggered Grid layout
that allows you to build Pinterest-style / Masonry layouts
without using any third-party packages.

Perfect for e-commerce apps, product grids, image galleries,
news cards, and dynamic height layouts.

---

## ✨ Features

🧱 Custom staggered layout

📏 Dynamic tile heights

📱 Fully responsive (Mobile / Tablet / PC)

🎯 Control tile span (cross axis count)

⚡ Lightweight & fast

❌ No third-party dependencies

♻️ Reusable for Flutter library creation

---

## ✨ Preview




<img width="193" height="434" alt="Screenshot 2026-02-11 at 11 16 41 AM" src="https://github.com/user-attachments/assets/e8b4fe7d-80e4-46c8-9f05-519e0a6220c4" />



---

## ✨ Installation
Add this to your package's pubspec.yaml file:
```
dependencies:
  custom_staggered_grid:
    path: ../custom_staggered_grid

```
▶️ From GitHub
```
dependencies:
  custom_staggered_grid:
    git:
      url: https://github.com/yourusername/custom_staggered_grid.git
```
Then Run:
```
flutter pub get
```
## 📁 Folder Structure
```
lib/
 └── custom_staggered_grid/
      ├── custom_staggered_grid.dart
      └── staggered_tile.dart

  ```
## 🚀 Usage (Demo App)

Below is a complete demo screen showcasing all buttons included in
**Advanced Button Pack**.

```
import 'package:flutter/material.dart';
import 'package:custom_staggered_grid/custom_staggered_grid.dart';
import 'package:custom_staggered_grid/staggered_tile.dart';

class StaggeredGridUserDemo extends StatelessWidget {
  const StaggeredGridUserDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Staggered Grid Demo"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: CustomStaggeredGrid(
          crossAxisCount: _getResponsiveCount(context),
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          tiles: _buildTiles(),
        ),
      ),
    );
  }

  /// 📱 Responsive Column Count
  int _getResponsiveCount(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    if (width > 1000) return 4; // Desktop
    if (width > 600) return 3;  // Tablet
    return 2;                   // Mobile
  }

  /// 🧱 Generate Tiles
  List<StaggeredTileModel> _buildTiles() {
    List<double> heights = [
      220, 180, 250, 200, 240, 190, 260, 210
    ];

    return List.generate(
      heights.length,
      (index) => StaggeredTileModel(
        mainAxisExtent: heights[index],
        crossAxisCellCount: 1,
        child: _productCard(index),
      ),
    );
  }

  /// 🛍 Example Product Card (E-commerce Style)
  Widget _productCard(int index) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 6,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: Column(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.blue.shade400,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(16),
                ),
              ),
              child: const Center(
                child: Icon(Icons.shopping_bag,
                    size: 40, color: Colors.white),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Product ${index + 1}",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  "₹999",
                  style: TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
```
## 📜 License
MIT License
```
Copyright (c) 2025 Excelsior Technologies

Permission is hereby granted, free of charge, to any person obtaining a copy  
of this software and associated documentation files (the "Software"), to deal  
in the Software without restriction, including without limitation the rights  
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell  
copies of the Software, and to permit persons to whom the Software is  
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all  
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED **"AS IS"**, WITHOUT WARRANTY OF ANY KIND, EXPRESS OR  
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,  
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.
```
