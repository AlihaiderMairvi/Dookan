import 'package:dokanapp/Models/BrandListingModel.dart';
import 'package:dokanapp/Provider/token.dart';
import 'package:dokanapp/Services/brand.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_overlay/loading_overlay.dart';
import 'package:provider/provider.dart';
class ProductScreenView extends StatefulWidget {
  const ProductScreenView({super.key});

  @override
  State<ProductScreenView> createState() => _ProductScreenViewState();
}

class _ProductScreenViewState extends State<ProductScreenView> {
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
  ];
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
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 20,top: 23,bottom: 28),
                child: Row(
                  children: [
                    Image.asset("assets/images/weat-product-img.png"),
                    Padding(
                      padding: const EdgeInsets.only(left: 6),
                      child: Text(
                        'Wheat',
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
              Divider(
                color: Color(0xffEEF0F6),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 20, top: 24,bottom: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Choose Brands",
                      style: GoogleFonts.inter(
                          fontWeight: FontWeight.w600,
                          fontSize: 18,
                          color: Color(0xff121212)),
                    ),
                  ],
                ),
              ),
              //Brands
              Padding(
                padding: const EdgeInsets.only(left: 18, right: 18,),
                child: LoadingOverlay(
                  isLoading: isLoading,
                  child: FutureProvider.value(
                    value: BrandServices()
                        .getAllBrands(tokenProvider.getToken()),
                    initialData: BrandListingModel(),
                    builder: (context, child) {
                      BrandListingModel brandListingModel =
                      context.watch<BrandListingModel>();
                      return brandListingModel.brands == null
                          ? Center(
                        child: CircularProgressIndicator(),
                      )
                          : SizedBox(
                        height: 90,
                        child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount:
                            brandListingModel.brands?.length ??
                                0,
                            itemBuilder: (context, index) {
                              final item =
                              brandListingModel.brands![index];
                              return Padding(
                                padding: const EdgeInsets.only(
                                    left: 0, right: 24),
                                child: Column(
                                  children: [
                                    CircleAvatar(
                                      radius: 30, // 60x60 size
                                      backgroundImage:
                                      NetworkImage(item.image ?? ''),
                                      backgroundColor: Colors.grey[
                                      200], // fallback if image fails
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      item.name ??
                                          '', // <-- show name from API
                                      style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500),
                                      overflow: TextOverflow
                                          .ellipsis, // handles long names
                                    ),
                                  ],
                                ),
                              );
                            }),
                      );
                    },
                  ),
                ),
              ),
              //Neon’s Wheat
              Padding(
                padding: const EdgeInsets.only(left: 20, top: 24,bottom: 14),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Neon’s Wheat",
                      style: GoogleFonts.inter(
                          fontWeight: FontWeight.w600,
                          fontSize: 18,
                          color: Color(0xff121212)),
                    ),
                  ],
                ),
              ),
              //set product
              SizedBox(
                height: 300,
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 0.55,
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
                            borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
                            child: Image.asset(
                              hoodie["image"],
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                          //price details
                          Padding(
                            padding: const EdgeInsets.only(top: 3,bottom: 3,left: 8,right: 8),
                            child: Container(
                              width : 144,
                              height : 100,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 9,bottom: 0,left: 8),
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
                                    padding: const EdgeInsets.only(top: 5, left: 8, right: 8),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        // Price Column
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              hoodie["price"],
                                              style: GoogleFonts.inter(
                                                fontWeight: FontWeight.w600,
                                                fontSize: 16,
                                                color: Color(0xffFF5934),
                                              ),
                                            ),
                                            SizedBox(height: 2), // spacing between price and subprice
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
                                          padding: const EdgeInsets.only(top: 5),
                                          child: Image.asset("assets/images/Heart.png"),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              decoration: BoxDecoration(
                                color: Color(0xffFCFCFD),
                                borderRadius: BorderRadius.circular(10)
                              ),
                            ),
                          ),
                          // BuyNow button
                          Padding(
                            padding: const EdgeInsets.only(top: 8,bottom: 3,left: 8,right: 8),
                            child: Container(
                              width: 144,
                              height: 38,
                              child: ElevatedButton(
                                onPressed: () {
                                  setState(() {
                                  });
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:Color(0xff121212),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10.0),
                                  ),
                                ),
                                child: Text("Buy Now",
                                    style: GoogleFonts.inter(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14,
                                      color: Color(0xffFFFFFF)
                                    )),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
