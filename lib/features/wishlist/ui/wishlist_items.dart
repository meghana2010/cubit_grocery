

import 'package:exam/features/cart/cubit/cart_cubit.dart';
import 'package:exam/features/wishlist/cubit/wishlist_cubit.dart';
import 'package:exam/features/wishlist/cubit/wishlist_state.dart';
import 'package:exam/features/wishlist/ui/wishlist_product_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';






class Wishlist extends StatefulWidget {
  const Wishlist({super.key});

  @override
  State<Wishlist> createState() => _WishlistState();
}

class _WishlistState extends State<Wishlist> {
  final WishlistCubit wishlistCubit = WishlistCubit();
  final CartCubit cartCubit = CartCubit();

  @override
  void initState() {
    wishlistCubit.loadWishlist();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Wishlist")),
      body: BlocConsumer<WishlistCubit, WishlistState>(
        bloc: wishlistCubit,
        listenWhen: (prev, curr) => curr is WishlistActionState,
        buildWhen: (prev, curr) => curr is! WishlistActionState,
        listener: (context, state) {
          if (state is WishlistItemRemoved) {
            ScaffoldMessenger.of(context)
                .showSnackBar(const SnackBar(content: Text("Removed from Wishlist")));
          } else if (state is WishlistItemAddedToCart) {
            ScaffoldMessenger.of(context)
                .showSnackBar(const SnackBar(content: Text("Added to Cart")));
                print("Added to Cart");
          }
        },
        builder: (context, state) {
          if (state is WishlistLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is WishlistSuccess) {
            return ListView.builder(
              itemCount: state.wishlistItems.length,
              itemBuilder: (context, index) {
                return WishlistProductTile(
                  productDetails: state.wishlistItems[index],
                  wishlistCubit: wishlistCubit,
                  cartCubit: cartCubit,
                );
              },
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}
