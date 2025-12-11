import 'package:exam/features/cart/cubit/cart_cubit.dart';
import 'package:exam/features/model/model_itmes.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';



class CartProductTile extends StatelessWidget {
  final ProductDetails productDetails;
  final CartCubit cartCubit;

  const CartProductTile({
    super.key,
    required this.productDetails,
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
            height: 100,
            width: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                fit: BoxFit.cover,
                image: NetworkImage(productDetails.image),
              ),
            ),
          ),

          const SizedBox(height: 10),

          Row(
            children: [
              Text(
                productDetails.name,
                style: GoogleFonts.lato(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          Row(
            children: [
              Text(
                "units: ${productDetails.unit}",
                style: GoogleFonts.lato(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "₹ ${productDetails.price}",
                style: GoogleFonts.lato(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Row(
                children: [
                  IconButton(
                    onPressed: () {
                      cartCubit.removeFromCart(productDetails);
                    },
                    icon: const Icon(Icons.shopping_cart, color: Colors.black),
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
