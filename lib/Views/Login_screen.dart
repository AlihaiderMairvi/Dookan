import 'package:dokanapp/Provider/token.dart';
import 'package:dokanapp/Services/auth.dart';
import 'package:dokanapp/Views/BottomBarScreen.dart';
import 'package:dokanapp/Views/Create_Account_Screen.dart';
import 'package:dokanapp/Views/Home_Screen.dart';
import 'package:dokanapp/Views/Orderscreen.dart';
import 'package:dokanapp/Views/Product_Screen.dart';
import 'package:dokanapp/Views/PrivacyPolicy.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class LoginScreenView extends StatefulWidget {
  LoginScreenView({super.key});

  @override
  State<LoginScreenView> createState() => _LoginScreenViewState();
}

class _LoginScreenViewState extends State<LoginScreenView> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    var tokenProvider = Provider.of<TokenProvider>(context);
    return Scaffold(
      appBar: AppBar(
          leading: IconButton(
        onPressed: () {
          Navigator.pop(context);
        },
        icon: Image.asset("assets/images/arrow_back_icon.png"),
      )),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(15.0),
            child: Column(
              children: [
                //Login
                Column(
                  children: [
                    Row(
                      children: [
                        Text(
                          'Login',
                          style: GoogleFonts.inter(
                              color: Color(0xff272727),
                              fontWeight: FontWeight.w700,
                              letterSpacing: -0.41,
                              fontSize: 28),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Text(
                          'Please enter the email and password associated with\nyour account.',
                          style: GoogleFonts.inter(
                              color: Color(0xff949494),
                              fontWeight: FontWeight.w400,
                              letterSpacing: -0.41,
                              fontSize: 13),
                        ),
                      ],
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 30, bottom: 30),
                  child: Container(
                    width: 342,
                    height: 56,
                    decoration: BoxDecoration(
                        color: Color(0xffF4F4F4),
                        borderRadius: BorderRadius.circular(4)),
                    child: Row(
                      children: [
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(left: 12),
                            child: TextFormField(
                              controller: emailController,
                              decoration: InputDecoration(
                                  border: InputBorder.none,
                                  hintText: "Email",
                                  hintStyle: GoogleFonts.inter(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xffADADAF))),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
                Container(
                  width: 342,
                  height: 56,
                  decoration: BoxDecoration(
                      color: Color(0xffF4F4F4),
                      borderRadius: BorderRadius.circular(4)),
                  child: Row(
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(left: 12),
                          child: TextFormField(
                            controller: passwordController,
                            decoration: InputDecoration(
                                border: InputBorder.none,
                                hintText: "Password",
                                hintStyle: GoogleFonts.inter(
                                    color: Color(0xffADADAF),
                                    fontSize: 15,
                                    fontWeight: FontWeight.w500)),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                isLoading
                    ? Center(
                        child: CircularProgressIndicator(),
                      )
                    : Padding(
                        padding: const EdgeInsets.only(top: 260),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 300,
                              height: 56,
                              child: ElevatedButton(
                                  onPressed: () async {
                                    if (emailController.text.isEmpty) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(SnackBar(
                                              content:
                                                  Text('Email is empty.')));
                                      return;
                                    }
                                    if (passwordController.text.isEmpty) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(SnackBar(
                                              content: Text(
                                                  'Password must enter.')));
                                      return;
                                    }
                                    try {
                                      isLoading = true;
                                      setState(() {});
                                      await AuthServices()
                                          .loginUser(
                                              email: emailController.text,
                                              password: passwordController.text)
                                          .then((val) {
                                        isLoading = false;
                                        setState(() {});
                                        tokenProvider
                                            .setToken(val.token.toString());
                                        showDialog(
                                            context: context,
                                            builder: (context) {
                                              return AlertDialog(
                                                //title: Text("Message"),
                                                content: Padding(
                                                  padding:
                                                  const EdgeInsets.only(
                                                      top: 50),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .center,
                                                    children: [
                                                      Text(
                                                        "LogIn!!",
                                                        style:
                                                        GoogleFonts.raleway(
                                                            fontSize: 40,
                                                            fontWeight:
                                                            FontWeight
                                                                .w700,
                                                            color: Color(
                                                                0xffFF5934)),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                actions: [
                                                  Row(
                                                    mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .center,
                                                    children: [
                                                      Container(
                                                        width: 100,
                                                        height: 50,
                                                        decoration:
                                                        BoxDecoration(
                                                          color:
                                                          Color(0xffFF5934),
                                                          borderRadius:
                                                          BorderRadius
                                                              .circular(10),
                                                        ),
                                                        child: TextButton(
                                                            onPressed: () {
                                                              Navigator.push(
                                                                  context,
                                                                  MaterialPageRoute(
                                                                      builder:
                                                                          (context) =>
                                                                          BottomBarView()));
                                                            },
                                                            child: Text(
                                                              "Ok",
                                                              style: GoogleFonts.raleway(
                                                                  fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                                  fontSize: 25,
                                                                  color: Color(
                                                                      0xffFFFFFF)),
                                                            )),
                                                      ),
                                                    ],
                                                  )
                                                ],
                                              );
                                            });
                                      });
                                    } catch (e) {
                                      isLoading = false;
                                      setState(() {});
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(SnackBar(
                                              content: Text(e.toString())));
                                    }
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Color(0xffFF5934),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10.0),
                                    ),
                                    padding: EdgeInsets.only(
                                        top: 11,
                                        bottom: 11,
                                        right: 48.6,
                                        left: 48.6),
                                  ),
                                  child: Text(
                                    "Login",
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
                        width: 300,
                        height: 63,
                        child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          CreateAccountScreenView()));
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
                                      "Don’t have an account?",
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
                                      "Create Account",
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
      ),
    );
  }
}
