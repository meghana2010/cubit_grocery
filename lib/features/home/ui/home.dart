import 'package:exam/features/cart/ui/cart_items.dart';
import 'package:exam/features/home/cubit/home_cubit.dart';
import 'package:exam/features/home/cubit/home_state.dart';
import 'package:exam/features/home/ui/home_product_tile.dart';
import 'package:exam/features/home/ui/profile.dart';
import 'package:exam/features/wishlist/ui/wishlist_items.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
XFile? pickedImage;
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final HomeCubit homeCubit = HomeCubit();
  int selectedIndex = 0;

  @override
  void initState() {
    homeCubit.loadHomeProducts();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: selectedIndex,
        children: [
          _buildHomeScreen(context),
          _buildProfileScreen(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        selectedItemColor: const Color.fromARGB(255, 81, 189, 235),
        selectedLabelStyle: GoogleFonts.lato(fontWeight: FontWeight.bold),
        unselectedLabelStyle: GoogleFonts.lato(fontWeight: FontWeight.bold),
        onTap: (index) => setState(() => selectedIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }

  Widget _buildHomeScreen(BuildContext context) {
    return BlocConsumer<HomeCubit, HomeState>(
      bloc: homeCubit,
      listenWhen: (prev, curr) => curr is HomeActionState,
      buildWhen: (prev, curr) => curr is! HomeActionState,
      listener: (context, state) {
        if (state is HomeCartNavigate) {
          Navigator.push(context, MaterialPageRoute(builder: (_) => Cart()));
        } else if (state is HomeWishlistNavigate) {
          Navigator.push(context, MaterialPageRoute(builder: (_) => Wishlist()));
        } else if (state is HomeCartClicked) {
          ScaffoldMessenger.of(context)
              .showSnackBar(const SnackBar(content: Text("Cart Item Clicked!")));
        } else if (state is HomeWishlistClicked) {
          ScaffoldMessenger.of(context)
              .showSnackBar(const SnackBar(content: Text("Wishlist Item Clicked!")));
        }
      },
      builder: (context, state) {
        if (state is HomeLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is HomeSuccess) {
          return Scaffold(
            appBar: AppBar(
  backgroundColor: const Color.fromARGB(255, 158, 211, 241),
  title: Center(
    child: Text(
      'Grocery App',
      style: GoogleFonts.lato(fontWeight: FontWeight.bold, fontSize: 25),
    ),
  ),

  leadingWidth: 40,
leading: Padding(
  padding: const EdgeInsets.only(left: 8.0),
  child: InkWell(
    borderRadius: BorderRadius.circular(20),
    onTap: () async {
      final file = await ImagePicker().pickImage(source: ImageSource.gallery);
      if (file != null) {
        setState(() {
          pickedImage = file;
        });
      }
    },
    child: CircleAvatar(
      radius: 16,
      backgroundImage: pickedImage != null
          ? FileImage(File(pickedImage!.path))
          : const AssetImage('asset/images/image.png'),
    ),
  ),
),


  actions: [
    IconButton(
        onPressed: () => homeCubit.goToWishlistPage(),
        icon: const Icon(Icons.favorite_border)),
    IconButton(
        onPressed: () => homeCubit.goToCartPage(),
        icon: const Icon(Icons.shopping_cart_checkout_outlined)),
  ],
),

            body: GridView.builder(
              itemCount: state.products.length,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 0.8,
                  ),
              itemBuilder: (context, index) {
                return HomeProductTile(
                  homeCubit: homeCubit,
                  productDetails: state.products[index],
                );
              },
            ),
          );
        }

        return const SizedBox();
      },
    );
  }

  Widget _buildProfileScreen() {
    return const ProfilePage();
  }
}
