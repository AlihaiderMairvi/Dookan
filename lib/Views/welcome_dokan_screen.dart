import 'package:dokanapp/Views/Create_Account_Screen.dart';
import 'package:dokanapp/Views/Login_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class WelcomeDokanScreenView extends StatelessWidget {
  const WelcomeDokanScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                height: 250,
                decoration: BoxDecoration(color: Color(0xffEEF0F6)),
                child: Padding(
                  padding: const EdgeInsets.only(top: 70, left: 21),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Image.asset('assets/images/dokan_relailer_text.png'),
                    ],
                  ),
                ),
              ),
              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 20, top: 30),
                    child: Row(
                      children: [
                        Text(
                          'Welcome to Dokan!',
                          style: GoogleFonts.inter(
                              color: Color(0xff272727),
                              fontWeight: FontWeight.w600,
                              fontSize: 28),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding:
                        const EdgeInsets.only(left: 20, right: 20, top: 24),
                    child: Row(
                      children: [
                        Image.asset('assets/images/shopping-cart 1.png'),
                        Padding(
                          padding: const EdgeInsets.only(left: 6),
                          child: Text(
                            'We make shopping for your business easier\nthan ever before',
                            style: GoogleFonts.inter(
                                color: Color(0xff949494),
                                fontWeight: FontWeight.w400,
                                fontSize: 13),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding:
                        const EdgeInsets.only(left: 20, right: 20, top: 24),
                    child: Row(
                      children: [
                        Image.asset('assets/images/shopping-cart 2.png'),
                        Padding(
                          padding: const EdgeInsets.only(left: 6),
                          child: Text(
                            'Our app offers extensive product listings',
                            style: GoogleFonts.inter(
                                color: Color(0xff949494),
                                fontWeight: FontWeight.w400,
                                fontSize: 13),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding:
                        const EdgeInsets.only(left: 20, right: 20, top: 24),
                    child: Row(
                      children: [
                        Image.asset('assets/images/shopping-cart 3.png'),
                        Padding(
                          padding: const EdgeInsets.only(left: 6),
                          child: Text(
                            'Our ordering system is user-friendly',
                            style: GoogleFonts.inter(
                                color: Color(0xff949494),
                                fontWeight: FontWeight.w400,
                                fontSize: 13),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding:
                        const EdgeInsets.only(left: 20, right: 20, top: 24),
                    child: Row(
                      children: [
                        Image.asset('assets/images/shopping-cart 4.png'),
                        Padding(
                          padding: const EdgeInsets.only(left: 6),
                          child: Text(
                            'Find everything you need to keep your business\nrunning smoothly',
                            style: GoogleFonts.inter(
                                color: Color(0xff949494),
                                fontWeight: FontWeight.w400,
                                fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding:
                        const EdgeInsets.only(left: 20, right: 20, top: 24),
                    child: Row(
                      children: [
                        Image.asset('assets/images/shopping-cart 5.png'),
                        Padding(
                          padding: const EdgeInsets.only(left: 6),
                          child: Text(
                            'Start shopping now and experience the\nconvenience!',
                            style: GoogleFonts.inter(
                                color: Color(0xff949494),
                                fontWeight: FontWeight.w400,
                                fontSize: 13),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              //create account buttons
              Padding(
                padding: const EdgeInsets.only(top: 60),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 335,
                      height: 56,
                      child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        CreateAccountScreenView()));
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xffFF5934),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                            padding: EdgeInsets.only(
                                top: 11, bottom: 11, right: 48.6, left: 48.6),
                          ),
                          child: Text(
                            "Create Account",
                            style: GoogleFonts.inter(
                                fontWeight: FontWeight.w500,
                                fontSize: 15,
                                color: Color(0xffFFFFFF)),
                          )),
                    ),
                  ],
                ),
              ),
              //Have an account
              Padding(
                padding: const EdgeInsets.only(top: 10, bottom: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 335,
                      height: 63,
                      child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => LoginScreenView()));
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xffFFFFFF),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                            padding: EdgeInsets.only(
                                top: 12, bottom: 11, right: 48.6, left: 48.6),
                          ),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "Have an account?",
                                    style: GoogleFonts.inter(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14,
                                        color: Color(0xffBDBDBD)),
                                  ),
                                ],
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "Login",
                                    style: GoogleFonts.inter(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14,
                                        color: Color(0xffFF5934)),
                                  ),
                                ],
                              ),
                            ],
                          )),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
