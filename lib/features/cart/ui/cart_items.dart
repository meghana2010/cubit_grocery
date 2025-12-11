import 'package:exam/features/cart/cubit/cart_cubit.dart';
import 'package:exam/features/cart/cubit/cart_state.dart';
import 'package:exam/features/cart/ui/cart_product_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';




class Cart extends StatefulWidget {
  const Cart({super.key});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  final CartCubit cartCubit = CartCubit();

  @override
  void initState() {
    cartCubit.loadCart();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Cart")),
      body: BlocConsumer<CartCubit, CartState>(
        bloc: cartCubit,
        listenWhen: (prev, curr) => curr is CartActionState,
        buildWhen: (prev, curr) => curr is! CartActionState,
        listener: (context, state) {
          if (state is CartItemRemoved) {
            ScaffoldMessenger.of(context)
                .showSnackBar(const SnackBar(content: Text("Item Removed from Cart")));
          }
        },
        builder: (context, state) {
          if (state is CartLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is CartSuccess) {
            return ListView.builder(
              itemCount: state.cartItems.length,
              itemBuilder: (context, index) {
                return CartProductTile(
                  productDetails: state.cartItems[index],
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
