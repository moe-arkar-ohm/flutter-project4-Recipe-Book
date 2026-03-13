
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/recipe.dart';
import '../providers/recipe_provider.dart';

class AddRecipeScreen extends StatefulWidget{
  const AddRecipeScreen({super.key});

  @override
  State<AddRecipeScreen> createState() => _AddRecipeScreenState();
}

class _AddRecipeScreenState extends State<AddRecipeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _imageUrlController = TextEditingController();
  final _ingredientsController = TextEditingController();
  final _instructionsController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _imageUrlController.dispose();
    _ingredientsController.dispose();
    _instructionsController.dispose();
    super.dispose();
  }

  void _saveRecipe() {
      if(_formKey.currentState!.validate()){
        final ingredients = _ingredientsController.text.split(',')
            .map((e) => e.trim())
            .where((e)=> e.isNotEmpty)
            .toList();

        final recipe = Recipe(
          id: DateTime.now().toString(),
          title: _titleController.text,
          imageUrl: _imageUrlController.text,
          ingredients: ingredients,
          instructions: _instructionsController.text,
        );
        Provider.of<RecipeProvider>(context, listen: false).addRecipe(recipe);

  }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Recipe'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
      child: Form(
        key: _formKey,
        child: ListView(
          children: [
            TextFormField(
              controller:_titleController,
              decoration: const InputDecoration(labelText: 'Recipe Title'),
              validator: (value) {
                if (value == null || value.isEmpty ) {
                  return 'Please enter an image URL';
                }
                return null;
              },
            ),
            TextFormField(
              controller: _imageUrlController,
              decoration: const InputDecoration(labelText: 'Image URL'),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter an image URL';
                }
                return null;
              },
            ),
            TextFormField(
              controller: _ingredientsController,
                decoration: const InputDecoration(
                  labelText: 'Ingredients (comma-separeted)',
                ),
              validator: (value) {
              if(value == null || value.isEmpty) {
                return 'Please enter ingredients';
              }
              return null;
              },
            ),
            TextFormField(
              controller: _instructionsController,
                decoration: const InputDecoration(
                labelText: 'Instructions',
                  alignLabelWithHint: true,
                ),
              maxLines: 5,
              validator: (value) {
                if(value == null || value.isEmpty) {
                  return 'Please enter instructions';
                }
                return null;
              },
            ),
            const SizedBox(height:20),
            ElevatedButton(onPressed: _saveRecipe, child: const Text('Save Recipe'),
            ),
          ],
        ),
      ),
      )
    );
  }
}