
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:recipe/widget/orange_button.dart';

import '../routes/app_route.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) => AnnotatedRegion(
      child: Scaffold(
        body: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset('assets/backgrounds/warm_kitchen.jpg' , fit: BoxFit.cover,),
            const DecoratedBox(
                decoration: BoxDecoration(
                    gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0x66000000),
                          Color(0x22000000),
                          Color(0x88000000),
                        ]
                    )
                )
            ),
            Align(
                alignment: Alignment.bottomCenter,
                child: FractionallySizedBox(
                    heightFactor: .49,
                    widthFactor: 1,
                    // child: Image.asset('assets/branding/onboarding_food_hero.jpg' , fit: BoxFit.cover,),
                    child: ShaderMask(
                        shaderCallback: ( bound ) => const LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [ Colors.transparent, Colors.black , Colors.black ],
                            stops: [ 0 , .2 , 1]
                        ).createShader( bound ),
                        blendMode: BlendMode.dstIn,
                        child: Image.asset('assets/branding/onboarding_food_hero.jpg' , fit: BoxFit.cover,))
                )
            ),
            SafeArea(
                child:
                Padding(
                  padding: const EdgeInsets.fromLTRB( 34, 0, 34, 28 ),
                  child: Column(
                    children: [
                      Spacer( flex: 3,),
                      Image.asset('assets/icons/png/chef_hat_white.png' , width: 86, height: 76,),
                      Text('Savor', style: TextStyle( color: Colors.white , fontFamily: 'Georgia' , fontSize: 72),),
                      Text('Discover Cock Enjoy', style: TextStyle( color: Colors.white),),
                      Spacer( flex: 6,),
                      SizedBox(
                        width: double.infinity,
                        child: OrangeButton(
                          label: 'Get Started',
                          height: 58,
                          trailingAtEdge: true,
                          onPressed: () => Navigator.pushReplacementNamed(context, AppRoutes.home),
                          trailing: Container(
                            width: 40,
                            height: 40,
                            decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle
                            ),
                            child: const Icon(
                              Icons.arrow_forward_rounded,
                              color: Color(0xFF38302B),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                )
            )
          ],
        ),
        // body: Container(
        //   width: double.infinity,
        //   height: double.infinity,
        //   decoration: BoxDecoration(
        //     image: DecorationImage(
        //         image: AssetImage('assets/backgrounds/warm_kitchen.jpg'),
        //         fit: BoxFit.cover
        //     )
        //   ),
        // ),
      ),
      value: SystemUiOverlayStyle.light
  );
}
