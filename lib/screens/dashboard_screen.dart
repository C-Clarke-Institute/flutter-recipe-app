
import 'package:flutter/material.dart';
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
              Text('Dashboard Page'),
              ElevatedButton(
                  onPressed: () {
                    // Navigator.push(
                    //     context,
                    //     MaterialPageRoute(
                    //         builder: ( context ) => ExploreScreen()
                    //     )
                    // );

                    Navigator.pushNamed(context, '/explore');
                  },
                  child: Text('Navigate Explore')
              )
            ],
          )
      ),
    );
  }
}
