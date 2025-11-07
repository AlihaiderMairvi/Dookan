import 'package:dokanapp/Models/Profile.dart';
import 'package:dokanapp/Provider/token.dart';
import 'package:dokanapp/Services/Profile.dart';
import 'package:dokanapp/Views/Home_Screen.dart';
import 'package:dokanapp/Views/Login_screen.dart';
import 'package:dokanapp/Views/Order_placed.dart';
import 'package:dokanapp/Views/PrivacyPolicy.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_overlay/loading_overlay.dart';
import 'package:provider/provider.dart';

class ProfileSettingView extends StatelessWidget {
  ProfileSettingView({super.key});

  List<Map<String, dynamic>> profileList = [
    {"title": "Account Settings"},
    {"title": "Terms & Conditions"},
    {"title": "Privacy Policy"},
    {"title": "Help & Support"},
    {"title": "Rate Our App"},
  ];

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    var tokenProvider = Provider.of<TokenProvider>(context);
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: FutureProvider<ProfileModel?>.value(
            value: ProfileServices().getAllProfile(tokenProvider.getToken()),
            initialData: null,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(
                      left: 20, top: 50, bottom: 28, right: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 6),
                        child: Text(
                          'Profile ',
                          style: GoogleFonts.inter(
                              color: Color(0xff272727),
                              fontWeight: FontWeight.w700,
                              letterSpacing: -1,
                              fontSize: 24),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {},
                        child: Icon(
                          Icons.more_vert_outlined,
                        ),
                      )
                    ],
                  ),
                ),
                LoadingOverlay(
                  isLoading: isLoading,
                  child: Consumer<ProfileModel?>(
                      builder: (context, profileModel, child) {
                    // loading
                    if (profileModel == null) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    // no profile
                    if (profileModel.user == null) {
                      return const Center(child: Text("No profile found"));
                    }
                    final user = profileModel.user!;
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.white70),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: ListTile(
                            title: Text(user.name ?? '',
                                style: GoogleFonts.inter(
                                    fontWeight: FontWeight.w600, fontSize: 12)),
                            subtitle: Wrap(children: <Widget>[
                              Row(
                                children: [
                                  Text(
                                    user.email ?? '',
                                    style: GoogleFonts.inter(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 10,
                                        color: Color(0xffFF5934)),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 10,
                              ),
                              Row(
                                children: [
                                  Text(user.phoneNumber ?? '',
                                      style: GoogleFonts.gabarito(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 10)),
                                ],
                              ),
                            ]),
                            trailing: TextButton(
                                onPressed: () {
                                  //Navigator.push(context, MaterialPageRoute(builder: (context)=>AddressscreenView()));
                                },
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                      bottom: 20, left: 20),
                                  child:
                                      Image.asset("assets/images/edit-img.png"),
                                )),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
                ListView.builder(
                    itemCount: profileList.length,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, i) {
                      final profile = profileList[i];
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.white70),
                          child: ListTile(
                            title: Text(
                              profile["title"],
                              style: GoogleFonts.inter(
                                  fontSize: 15, fontWeight: FontWeight.w500),
                            ),
                            trailing: Icon(Icons.arrow_forward_ios),
                            onTap: () {
                              if (i == 0) {
                              } else if (i == 1) {
                              } else if (i == 2) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          PrivacyPolicyView()),
                                );
                              }
                            },
                          ),
                        ),
                      );
                    }),
                Padding(
                  padding: const EdgeInsets.only(left: 10, right: 10, top: 10),
                  child: Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Color(0xffFFFFFF)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextButton(
                          onPressed: () {
                            showModalBottomSheet(
                                context: context,
                                isScrollControlled: true,
                                builder: (context) {
                                  return Container(
                                    height: MediaQuery.of(context).size.height *
                                        0.35,
                                    child: SingleChildScrollView(
                                      child: Column(
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.only(
                                                left: 20, right: 20, top: 16),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  "Are you sure?",
                                                  style: GoogleFonts.inter(
                                                      fontSize: 16,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      color: Color(0xff121212)),
                                                ),
                                                IconButton(
                                                    onPressed: () {
                                                      Navigator.pop(context);
                                                    },
                                                    icon: Image.asset(
                                                        "assets/images/cancle-btn.png"))
                                              ],
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.only(
                                                top: 14, bottom: 14),
                                            child: Divider(
                                              thickness: 1,
                                              color: Color(0xffF4F5F9),
                                              // You can customize this color
                                              height: 1,
                                            ),
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              RichText(
                                                text: TextSpan(
                                                    style: GoogleFonts.inter(
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: 11,
                                                        color:
                                                            Color(0xffADADAF)),
                                                    children: [
                                                      TextSpan(
                                                        text:
                                                            "Are you sure you want to ",
                                                      ),
                                                      TextSpan(
                                                        text:
                                                            "delete your account\npermanently",
                                                        style: GoogleFonts.inter(
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontSize: 11,
                                                            color: Color(
                                                                0xffEF233C)),
                                                      ),
                                                      TextSpan(
                                                        text:
                                                            "? This will erase all your saved data, order\n",
                                                        style: GoogleFonts.inter(
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontSize: 11,
                                                            color: Color(
                                                                0xffADADAF)),
                                                      ),
                                                      TextSpan(
                                                        text:
                                                            "history, and personalized recommendations. Click\n",
                                                        style: GoogleFonts.inter(
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontSize: 11,
                                                            color: Color(
                                                                0xffADADAF)),
                                                      ),
                                                      TextSpan(
                                                        text: "Delete",
                                                        style: GoogleFonts.inter(
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontSize: 11,
                                                            color: Color(
                                                                0xff121212)),
                                                      ),
                                                      TextSpan(
                                                        text: "to proceed, or",
                                                        style: GoogleFonts.inter(
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontSize: 11,
                                                            color: Color(
                                                                0xffADADAF)),
                                                      ),
                                                      TextSpan(
                                                        text: "Cancel",
                                                        style: GoogleFonts.inter(
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontSize: 11,
                                                            color: Color(
                                                                0xff121212)),
                                                      ),
                                                      TextSpan(
                                                        text:
                                                            "to keep your account and\n",
                                                        style: GoogleFonts.inter(
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontSize: 11,
                                                            color: Color(
                                                                0xffADADAF)),
                                                      ),
                                                      TextSpan(
                                                        text: "data intact.",
                                                        style: GoogleFonts.inter(
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontSize: 11,
                                                            color: Color(
                                                                0xffADADAF)),
                                                      ),
                                                    ]),
                                              ),
                                            ],
                                          ),
                                          Padding(
                                            padding:
                                                const EdgeInsets.only(top: 10),
                                            child: Container(
                                              width: 375,
                                              height: 90,
                                              decoration: BoxDecoration(
                                                  border: Border(
                                                      top: BorderSide(
                                                          color: Color(
                                                              0xffD3D3D3))),
                                                  color: Color(0xffFFFFFF)),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  //home button
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            top: 0,
                                                            bottom: 0,
                                                            left: 0,
                                                            right: 8),
                                                    child: Container(
                                                      width: 140,
                                                      height: 48,
                                                      child: ElevatedButton(
                                                        onPressed: () {},
                                                        style: ElevatedButton
                                                            .styleFrom(
                                                          backgroundColor:
                                                              Color(0xff121212),
                                                          shape:
                                                              RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        10.0),
                                                          ),
                                                        ),
                                                        child: Text("Cancel",
                                                            style: GoogleFonts.inter(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                                fontSize: 15,
                                                                color: Color(
                                                                    0xffFFFFFF))),
                                                      ),
                                                    ),
                                                  ),
                                                  //View Orders button
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            top: 0,
                                                            bottom: 0,
                                                            left: 0,
                                                            right: 0),
                                                    child: Container(
                                                      width: 140,
                                                      height: 48,
                                                      child: ElevatedButton(
                                                        onPressed: () async {
                                                          final tokenProvider =
                                                              Provider.of<
                                                                      TokenProvider>(
                                                                  context,
                                                                  listen:
                                                                      false);
                                                          await tokenProvider
                                                              .logout();

                                                          Navigator.pop(
                                                              context); // Close bottom sheet
                                                          Navigator
                                                              .pushAndRemoveUntil(
                                                            context,
                                                            MaterialPageRoute(
                                                                builder: (_) =>
                                                                    LoginScreenView()),
                                                            (route) =>
                                                                false, // remove all previous routes
                                                          );
                                                        },
                                                        style: ElevatedButton
                                                            .styleFrom(
                                                          backgroundColor:
                                                              Color(0xffFFEDED),
                                                          shape:
                                                              RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        10.0),
                                                          ),
                                                        ),
                                                        child: Text(
                                                            "Yes, LogOut",
                                                            style: GoogleFonts.inter(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                                fontSize: 14,
                                                                color: Color(
                                                                    0xffEF233C))),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 6,
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                });
                          },
                          child: Text(
                            "Logout",
                            style: GoogleFonts.urbanist(
                                color: Color(0xffF75555),
                                fontSize: 18,
                                fontWeight: FontWeight.w600),
                          ),
                        ),
                        IconButton(
                            onPressed: () {},
                            icon: Icon(Icons.arrow_forward_ios))
                      ],
                    ),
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
