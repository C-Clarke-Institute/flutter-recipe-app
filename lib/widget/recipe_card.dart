
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:recipe/models/recipe.dart';
import 'package:recipe/providers/recipe_provider.dart';

class RecipeCard extends StatelessWidget {
  const RecipeCard({
    super.key,
    required this.recipe
  });

  final Recipe recipe;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 180,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: null,
        child: Column(
          children: [
            AspectRatio(
              aspectRatio: 1,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(
                      recipe.image,
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.cover,
                    ),
                    Positioned(
                        top: 11,
                        left: 10,
                        child: Container(
                          padding: EdgeInsets.symmetric( horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues( alpha: .96),
                            borderRadius: BorderRadius.circular(20)
                          ),
                          child: Text('${recipe.totalMinutes} min', style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700
                          ),),
                        )
                    ),
                    Positioned(
                        top: 0,
                        right: 0,
                        child: IconButton(
                            onPressed: () {
                              context.read<RecipeProvider>().toggleFav( recipe.id );
                            },
                            icon: Stack(
                              children: [
                                Icon(
                                  Icons.favorite,
                                  color: Colors.white,
                                  size: 27,
                                ),
                                Padding(
                                    padding: EdgeInsets.all(3),
                                    child: Icon(
                                      context.watch<RecipeProvider>().isFavourite( recipe.id) ? Icons.favorite : Icons.favorite_border_outlined,
                                      size: 21,
                                      color: context.watch<RecipeProvider>().isFavourite( recipe.id) ? Color(0xFFFF6A00) : Colors.grey,
                                    ),
                                )

                              ],
                            )
                        )
                    )
                  ],
                ),
              ),
            ),
            SizedBox( height: 10,),
            Row(
              children: [
                Expanded(
                    child: Text(
                      recipe.name , maxLines: 2, overflow: TextOverflow.ellipsis,
                      style: TextStyle( fontSize: 13, height: 1.25, fontWeight: FontWeight.w700),
                    )
                ),
                SizedBox( width: 3,),
                Row(
                  children: [
                    Icon(Icons.star_rounded, color: Color(0xFFFF6A00), size: 17,),
                    Text( recipe.rating.toStringAsFixed(1), style: TextStyle( fontSize: 13, color: Color(0xFFFF6A00) , fontWeight: FontWeight.w600),)
                  ],
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
