import 'package:exam/features/home/cubit/home_cubit.dart';
import 'package:exam/features/model/model_itmes.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeProductTile extends StatelessWidget {
  final ProductDetails productDetails;
  final HomeCubit homeCubit;

  const HomeProductTile({
    super.key,
    required this.productDetails,
    required this.homeCubit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin:  EdgeInsets.all(10),
      padding:  EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Container(
            height: 70,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              image: DecorationImage(
                image: NetworkImage(productDetails.image),
                fit: BoxFit.fill,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Row(children: [
            Text(productDetails.name,
                style: GoogleFonts.lato(
                    fontSize: 12, fontWeight: FontWeight.bold)),
          ]),
          Row(children: [
            Text("units: ${productDetails.unit}",
                style: GoogleFonts.lato(
                    fontSize: 12, fontWeight: FontWeight.bold)),
          ]),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text("\$${productDetails.price}",
                  style: GoogleFonts.lato(
                      fontSize: 11, fontWeight: FontWeight.bold)),
              Row(
                children: [
                  IconButton(
                    onPressed: () => homeCubit.addToWishlist(productDetails),
                    icon: const Icon(Icons.favorite_border),
                    iconSize: 20,
                  ),
                  IconButton(
                    onPressed: () => homeCubit.addToCart(productDetails),
                    icon: const Icon(Icons.shopping_cart_checkout_outlined),
                    iconSize: 20,
                  ),
                ],
              ),
            ],
          )
        ],
      ),
    );
  }
}
