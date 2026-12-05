
import 'package:flutter/material.dart';

class IngrediantScreen extends StatelessWidget {
  const IngrediantScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Ingrediant Screen'),
            ElevatedButton(
                onPressed: () {
                  // Navigator.pop(context);
                  Navigator.popUntil(context, ModalRoute.withName('/explore') );
                },
                child: Text('Back')
            )
          ],
        ),
      ),
    );
  }
}
