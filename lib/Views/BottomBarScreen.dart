import 'package:dokanapp/Views/Cart.dart';
import 'package:dokanapp/Views/Home_Screen.dart';
import 'package:dokanapp/Views/Orderscreen.dart';
import 'package:dokanapp/Views/Profile_Screen.dart';
import 'package:dokanapp/Views/SavedItems.dart';
import 'package:flutter/material.dart';

//import 'Settings_Profile.dart';

class BottomBarView extends StatefulWidget {
  BottomBarView({super.key});

  @override
  State<BottomBarView> createState() => _BottomBarViewState();
}

class _BottomBarViewState extends State<BottomBarView> {
  int selectedIndex = 0;

  void _onitemTapped(int index) {
    setState(() {
      selectedIndex == index;
    });
  }

  List<Widget> screenList = [
    HomeScreenView(),
    CartScreenView(),
    OrderScreenView(),
    SaveditemsScreenView(),
    ProfileSettingView()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screenList.elementAt(selectedIndex),
      bottomNavigationBar: BottomNavigationBar(
          currentIndex: selectedIndex,
          type: BottomNavigationBarType.fixed,
          onTap: (val) {
            selectedIndex = val;
            setState(() {});
          },
          items: [
            BottomNavigationBarItem(
              icon: Image.asset(
                "assets/images/solar_home-.png",
                color: selectedIndex == 0 ? Color(0xffFF5934) : null,
              ),
              label: '',
            ),
            BottomNavigationBarItem(
                icon: Image.asset(
                  "assets/images/cart_bottom.png",
                  color: selectedIndex == 1 ? Color(0xffFF5934) : null,
                ),
                label: ''),
            BottomNavigationBarItem(
                icon: Image.asset(
                  "assets/images/doc_bottom.png",
                  color: selectedIndex == 2 ? Color(0xffFF5934) : null,
                ),
                label: ''),
            BottomNavigationBarItem(
                icon: Image.asset(
                  "assets/images/simple_heart.png",
                  color: selectedIndex == 3 ? Color(0xffFF5934) : null,
                ),
                label: ''),
            BottomNavigationBarItem(
                icon: Padding(
                  padding: const EdgeInsets.only(top: 3),
                  child: Image.asset(
                    "assets/images/personprofile1.png",
                    color: selectedIndex == 4 ? Color(0xffFF5934) : null,
                  ),
                ),
                label: ''),
          ]),
    );
  }
}
