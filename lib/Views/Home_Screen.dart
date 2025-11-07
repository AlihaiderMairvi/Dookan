import 'package:dokanapp/Models/CategoryListingModel.dart';
import 'package:dokanapp/Models/banner_listing.dart';
import 'package:dokanapp/Services/banner.dart';
import 'package:dokanapp/Services/categories.dart';
import 'package:dokanapp/Services/product.dart';
import 'package:dokanapp/Views/Product_details_screen.dart';
import 'package:dokanapp/Views/search_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:dokanapp/Provider/token.dart';
import 'package:loading_overlay/loading_overlay.dart';

import '../Models/ProductListingModel.dart';

class HomeScreenView extends StatefulWidget {
  const HomeScreenView({super.key});

  @override
  State<HomeScreenView> createState() => _HomeScreenViewState();
}

class _HomeScreenViewState extends State<HomeScreenView> {
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    var tokenProvider = Provider.of<TokenProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset("assets/images/menu-img.png"),
            Padding(
              padding: const EdgeInsets.only(right: 20),
              child: Image.asset("assets/images/title-text.png"),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 20),
              child: Image.asset("assets/images/bell-img.png"),
            ),
          ],
        ),
        titleSpacing: -5,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              //bigsale image
              LoadingOverlay(
                isLoading: isLoading,
                child: FutureProvider.value(
                  value:
                      BannerServices().getAllBanner(tokenProvider.getToken()),
                  initialData: BannerListingModel(),
                  builder: (context, child) {
                    BannerListingModel bannerListingModel =
                        context.watch<BannerListingModel>();
                    return bannerListingModel.banners == null
                        ? Center(
                            child: CircularProgressIndicator(),
                          )
                        : SizedBox(
                            height: MediaQuery.of(context).size.height * 0.25,
                            child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount:
                                    bannerListingModel.banners?.length ?? 0,
                                itemBuilder: (context, index) {
                                  final item =
                                      bannerListingModel.banners![index];
                                  return Padding(
                                    padding: const EdgeInsets.only(
                                        left: 24, right: 24),
                                    child: Container(
                                      width: 380, // Adjust width as needed
                                      height: 181,
                                      decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(10),
                                        image: DecorationImage(
                                          image:
                                              NetworkImage(item.image ?? ''),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                  );
                                }),
                          );
                  },
                ),
              ),
              //searchbar
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: TextField(
                  onChanged: (value) {
                    setState(() {});
                  },
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => SearchScreenView()));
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
                ),
              ),
              //Categories of products
              Padding(
                padding: const EdgeInsets.only(left: 18, right: 18),
                child: LoadingOverlay(
                  isLoading: isLoading,
                  child: FutureProvider.value(
                    value: CategoryServices()
                        .getAllCategories(tokenProvider.getToken()),
                    initialData: CategoryListingModel(),
                    builder: (context, child) {
                      CategoryListingModel categoryListingModel =
                          context.watch<CategoryListingModel>();
                      return categoryListingModel.categories == null
                          ? Center(
                              child: CircularProgressIndicator(),
                            )
                          : SizedBox(
                              height: 90,
                              child: ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  itemCount:
                                      categoryListingModel.categories?.length ??
                                          0,
                                  itemBuilder: (context, index) {
                                    final item =
                                        categoryListingModel.categories![index];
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
              //2nd row of categories of products
              Padding(
                padding: const EdgeInsets.only(left: 18, right: 18, top: 14),
                child: LoadingOverlay(
                  isLoading: isLoading,
                  child: FutureProvider.value(
                    value: CategoryServices()
                        .getAllCategories(tokenProvider.getToken()),
                    initialData: CategoryListingModel(),
                    builder: (context, child) {
                      CategoryListingModel categoryListingModel =
                          context.watch<CategoryListingModel>();
                      return categoryListingModel.categories == null
                          ? Center(
                              child: CircularProgressIndicator(),
                            )
                          : SizedBox(
                              height: 90,
                              child: ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  itemCount:
                                      categoryListingModel.categories?.length ??
                                          0,
                                  itemBuilder: (context, index) {
                                    final item =
                                        categoryListingModel.categories![index];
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
              //recomended
              Padding(
                padding: const EdgeInsets.only(left: 20, top: 40),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Recommended for you",
                      style: GoogleFonts.inter(
                          fontWeight: FontWeight.w600,
                          fontSize: 18,
                          color: Color(0xff121212)),
                    ),
                  ],
                ),
              ),
              //images that are recommended
              Padding(
                padding: const EdgeInsets.only(
                    left: 18, right: 18, top: 20, bottom: 20),
                child: LoadingOverlay(
                  isLoading: isLoading,
                  child: FutureProvider.value(
                    value: ProductServices()
                        .getAllProducts(tokenProvider.getToken()),
                    initialData: ProductListingModel(),
                    builder: (context, child) {
                      ProductListingModel productListingModel =
                          context.watch<ProductListingModel>();
                      return productListingModel.products == null
                          ? Center(
                              child: CircularProgressIndicator(),
                            )
                          : SizedBox(
                              height: 190,
                              child: ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  itemCount:
                                      productListingModel.products?.length ?? 0,
                                  itemBuilder: (context, index) {
                                    final item =
                                        productListingModel.products![index];
                                    return Padding(
                                      padding: const EdgeInsets.only(
                                          left: 0, right: 24),
                                      child: GestureDetector(
                                        onTap: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    ProductDetailsScreenView(
                                                      product: item,
                                                    ) // pass item to next page
                                                ),
                                          );
                                        },
                                        child: Container(
                                          width: 183,
                                          height: 289,
                                          decoration: BoxDecoration(
                                            color: Color(0xffEEF0F6),
                                            // background color of rectangle
                                            borderRadius:
                                                BorderRadius.circular(10),
                                          ),
                                          child: Center(
                                            child: ClipOval(
                                              child: Image.network(
                                                item.image ?? '',
                                                width:
                                                    120, // size of circular image
                                                height: 120,
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                  }),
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
