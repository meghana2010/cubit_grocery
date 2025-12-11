import 'package:exam/features/cart/cubit/cart_cubit.dart';
import 'package:exam/features/model/model_itmes.dart';
import 'package:exam/features/wishlist/cubit/wishlist_cubit.dart';
import 'package:flutter/material.dart';

class WishlistProductTile extends StatelessWidget {
  final ProductDetails productDetails;
  final WishlistCubit wishlistCubit;
  final CartCubit cartCubit;

  const WishlistProductTile({
    super.key,
    required this.productDetails,
    required this.wishlistCubit,
    required this.cartCubit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Container(
            height: 200,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(productDetails.image),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(productDetails.name),
          Text("Unit: ${productDetails.unit}"),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("\₹ ${productDetails.price}"),
              Row(
                children: [
                  IconButton(
                    onPressed: () => wishlistCubit.removeFromWishlist(productDetails),
                    icon: const Icon(Icons.favorite, color: Colors.red),
                  ),
                  IconButton(
                    onPressed: () => wishlistCubit.addToCart(productDetails),
                    icon: const Icon(Icons.shopping_cart),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
