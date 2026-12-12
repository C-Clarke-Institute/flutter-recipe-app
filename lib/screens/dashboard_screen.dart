
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:recipe/providers/counter_provider.dart';
import 'package:recipe/providers/theme_provider.dart';
import 'package:recipe/screens/explore_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {


    return Scaffold(
      body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Dashboard Page', style: TextStyle( color: context.read<ThemeProvider>().isDarkTheme ? Colors.red : Colors.green),),
              Consumer<CounterProvider>(
                  builder: ( context , counterProvider, child ) {
                    return  Text( '${counterProvider.counter}' , style: Theme.of(context).textTheme.headlineLarge,);
                  }),
              ElevatedButton(
                  onPressed: () {
                    // Navigator.push(
                    //     context,
                    //     MaterialPageRoute(
                    //         builder: ( context ) => ExploreScreen()
                    //     )
                    // );

                    // Navigator.pushNamed(context, '/explore');
                    context.read<ThemeProvider>().toggleTheme();
                  },
                  child: Text('Navigate Explore')
              ),
              ElevatedButton(
                  onPressed: () {
                    // Navigator.push(
                    //     context,
                    //     MaterialPageRoute(
                    //         builder: ( context ) => ExploreScreen()
                    //     )
                    // );

                    // Navigator.pushNamed(context, '/explore');
                    context.read<CounterProvider>().increment();
                  },
                  child: Text('Increment')
              )
            ],
          )
      ),
    );
  }
}
