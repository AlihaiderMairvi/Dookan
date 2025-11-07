import 'package:dokanapp/Views/welcome_dokan_screen.dart';
import 'package:flutter/material.dart';

class Splash_screen_View extends StatefulWidget {
  Splash_screen_View({super.key});

  @override
  State<Splash_screen_View> createState() => _Splash_screen_ViewState();
}

class _Splash_screen_ViewState extends State<Splash_screen_View> {
  @override
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(Duration(seconds: 3),(){
      Navigator.push(context, MaterialPageRoute(builder: (context)=> WelcomeDokanScreenView()));
    });
  }

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffFF5934),
      body: Padding(
        padding: EdgeInsets.all(15.0),
        child: Column(
          children: [
            SizedBox(
              height: 280,
            ),
            Center(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset('assets/images/dokan_text.png'),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 120),
                        child: Image.asset('assets/images/retailer_text.png'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 350),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset('assets/images/skypulse_text.png'),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
