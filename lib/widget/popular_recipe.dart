
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:recipe/providers/recipe_provider.dart';
import 'package:recipe/widget/recipe_card.dart';

class PopularRecipe extends StatelessWidget {
  const PopularRecipe({super.key});

  @override
  Widget build(BuildContext context) {

    final popular = context.watch<RecipeProvider>().popular;
    return SizedBox(
      height: 250,
      child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemBuilder: ( context , index )  {
            return RecipeCard( recipe: popular[index],);
          },
          separatorBuilder: ( context, index) => SizedBox( width: 16,),
          itemCount: popular.length
      ),
    );
  }
}
