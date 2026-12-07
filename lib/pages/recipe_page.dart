import 'package:flutter/material.dart';
import 'package:recipes_app/theme/app_colors.dart';

class RecipePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.sage,
        title: const Text(
          "Recipes",
          style: TextStyle(color: AppColors.darkGreen),
        ),
        centerTitle: true,
      ),
      body: SafeArea(child: _buildUI()),
    );
  }

  Widget _buildUI() {
    return Column(
      children: [],
    );
  }
}