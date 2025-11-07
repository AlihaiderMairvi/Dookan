import 'package:dokanapp/Views/search_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SaveditemsScreenView extends StatefulWidget {
  const SaveditemsScreenView({super.key});

  @override
  State<SaveditemsScreenView> createState() => _SaveditemsScreenViewState();
}

class _SaveditemsScreenViewState extends State<SaveditemsScreenView> {
  final List<Map<String, dynamic>> Brands = [
    {"image": "assets/images/brand-1.png", "label": "Brand"},
    {"image": "assets/images/brand-2.png", "label": "Brand"},
    {"image": "assets/images/neon.png", "label": "Neon"},
    {"image": "assets/images/brand-3.png", "label": "Brand"},
    {"image": "assets/images/brand-4.png", "label": "Brand"},
  ];
  final List<Map<String, dynamic>> hoodies = [
    {
      "image": "assets/images/card-weat.png",
      "name": "Wheat Grain Bag",
      "price": "1200 Rs",
      "subprice": "1600 Rs"
    },
    {
      "image": "assets/images/card-weat.png",
      "name": "Wheat Grain Bag",
      "price": "1200 Rs",
      "subprice": "1600 Rs"
    },
    {
      "image": "assets/images/card-weat.png",
      "name": "Wheat Grain Bag",
      "price": "1200 Rs",
      "subprice": "1600 Rs"
    },
    {
      "image": "assets/images/card-weat.png",
      "name": "Wheat Grain Bag",
      "price": "1200 Rs",
      "subprice": "1600 Rs"
    },
    {
      "image": "assets/images/card-weat.png",
      "name": "Wheat Grain Bag",
      "price": "1200 Rs",
      "subprice": "1600 Rs"
    },
    {
      "image": "assets/images/card-weat.png",
      "name": "Wheat Grain Bag",
      "price": "1200 Rs",
      "subprice": "1600 Rs"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //     leading: IconButton(
      //       onPressed: () {
      //         Navigator.pop(context);
      //       },
      //       icon: Image.asset("assets/images/arrow_back_icon.png"),
      //     )),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 20, top: 23, bottom: 28),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 6),
                      child: Text(
                        'Saved Items',
                        style: GoogleFonts.inter(
                            color: Color(0xff272727),
                            fontWeight: FontWeight.w700,
                            letterSpacing: -1,
                            fontSize: 24),
                      ),
                    ),
                  ],
                ),
              ),
              //searchbar
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: TextField(
                  onChanged: (value) {
                    setState(() {});
                  },
                  decoration: InputDecoration(
                    hintText: 'Search',
                    hintStyle: GoogleFonts.inter(
                        fontWeight: FontWeight.w500,
                        fontSize: 15,
                        color: Color(0xffADADAF)),
                    filled: true,
                    fillColor: Color(0xffEEF0F6),
                    prefixIcon: Image.asset("assets/images/search-img.png"),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.white70, width: 1.5),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.white38, width: 2),
                    ),
                  ),
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => SearchScreenView()));
                  },
                ),
              ),
              //set divider
              Divider(
                color: Color(0xffEEF0F6),
              ),
              //set product
              Padding(
                padding: const EdgeInsets.only(top: 20),
                child: SizedBox(
                  height: MediaQuery.of(context).size.height * 1,
                  child: GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      childAspectRatio: 0.53,
                    ),
                    itemCount: hoodies.length,
                    itemBuilder: (context, index) {
                      final hoodie = hoodies[index];
                      return Card(
                        elevation: 0,
                        color: Color(0xffF4F4F4),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.vertical(
                                  top: Radius.circular(10)),
                              child: Image.asset(
                                hoodie["image"],
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                            //price details
                            Padding(
                              padding: const EdgeInsets.only(
                                  top: 3, bottom: 3, left: 8, right: 8),
                              child: Container(
                                width: MediaQuery.of(context).size.width,
                                height: MediaQuery.of(context).size.height*0.13,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(
                                          top: 9, bottom: 0, left: 8),
                                      child: Text(
                                        hoodie["name"],
                                        style: GoogleFonts.inter(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 14,
                                          color: Color(0xff121212),
                                        ),
                                      ),
                                    ),
                                    Divider(
                                      color: Color(0xffF5F6F9),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(
                                          top: 5, left: 8, right: 8),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          // Price Column
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                hoodie["price"],
                                                style: GoogleFonts.inter(
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 16,
                                                  color: Color(0xffFF5934),
                                                ),
                                              ),
                                              SizedBox(height: 2),
                                              // spacing between price and subprice
                                              Text(
                                                hoodie["subprice"],
                                                style: GoogleFonts.gabarito(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 12,
                                                  color: Color(0xff979798),
                                                ),
                                              ),
                                            ],
                                          ),
                                          //Heart Icon
                                          Padding(
                                            padding:
                                                const EdgeInsets.only(top: 5),
                                            child: Image.asset(
                                                "assets/images/Heart.png"),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                decoration: BoxDecoration(
                                    color: Color(0xffFCFCFD),
                                    borderRadius: BorderRadius.circular(10)),
                              ),
                            ),
                            // BuyNow button
                            Padding(
                              padding: const EdgeInsets.only(
                                  top: 8, bottom: 3, left: 15, right: 15),
                              child: Container(
                                width: MediaQuery.of(context).size.width,
                                height: MediaQuery.of(context).size.height*0.06,
                                child: ElevatedButton(
                                  onPressed: () {
                                    setState(() {});
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Color(0xff121212),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10.0),
                                    ),
                                  ),
                                  child: Text("Buy Now",
                                      style: GoogleFonts.inter(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 14,
                                          color: Color(0xffFFFFFF))),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
