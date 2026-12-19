
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:recipe/providers/counter_provider.dart';
import 'package:recipe/providers/recipe_provider.dart';
import 'package:recipe/providers/theme_provider.dart';
import 'package:recipe/screens/explore_screen.dart';
import 'package:recipe/widget/recipe_empty.dart';

import '../widget/image_custom_icon.dart';
import '../widget/popular_recipe.dart';
import '../widget/recipe_loading.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final provider = context.watch<RecipeProvider>();
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  IconButton(
                      padding: EdgeInsets.zero,
                      alignment: Alignment.centerLeft,
                      onPressed: null,
                      icon: ImageCustomIcon( name: 'menu', size: 24,)
                  ),
                  Spacer(),
                  IconButton(
                      onPressed: null,
                      icon: Badge.count(
                        smallSize: 8,
                        count: context.watch<CounterProvider>().counter,
                        maxCount: 10,
                        child: ImageCustomIcon( name: 'bell', size: 32,),
                      )
                  )
                ],
              ),
              SizedBox( height: 10,),
              Text('Good Morning, Prashan', style: TextStyle( fontSize: 14, color: Color(0xFF6E6965) ),),
              SizedBox( height: 10,),
              Text.rich(
                const TextSpan(
                  children: [
                    TextSpan( text: 'What would you like to\n'),
                    TextSpan( text: 'Cook' , style: TextStyle( color: Color(0xFFFF6A00))),
                    TextSpan( text: ' today?')
                  ]
                ),
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              SizedBox( height: 10,),
              Container(
                height: 40,
              ),
              SizedBox( height: 10,),
              Row(
                children: [
                  Expanded(child: Text('Popular Recipes', style: Theme.of(context).textTheme.titleMedium,)),
                  TextButton( onPressed: null, child: Text('View all', style: TextStyle( color: Color(0xFFFF6A00)),),)
                ],
              ),
              SizedBox( height: 10,),
              if( provider.isPopularLoading )
                RecipeLoading()
              else if ( provider.popularError != null && provider.popular.isEmpty )
                RecipeEmpty( title: 'Error on load recipes', message: provider.popularError!)
              else if ( provider.popular.isEmpty )
                RecipeEmpty()
              else
                PopularRecipe()

            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(onPressed: context.read<RecipeProvider>().loadPopularRecipe),
      ),
    );
  }
}
