import 'package:exam/data/cart_items.dart';
import 'package:exam/features/model/model_itmes.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartInitial());

  void loadCart() {
    emit(CartLoading());
    emit(CartSuccess(cartItems: CartItems));
  }

  void removeFromCart(ProductDetails product) {
    CartItems.remove(product);
    emit(CartSuccess(cartItems: CartItems));
    emit(CartItemRemoved());
  }
  
}
