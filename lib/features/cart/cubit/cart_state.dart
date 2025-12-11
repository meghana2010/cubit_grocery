import 'package:exam/features/model/model_itmes.dart';
import 'package:meta/meta.dart';


@immutable
abstract class CartState {}

@immutable
abstract class CartActionState extends CartState {}

class CartInitial extends CartState {}

class CartLoading extends CartState {}

class CartSuccess extends CartState {
  final List<ProductDetails> cartItems;
  CartSuccess({required this.cartItems});
}

class CartItemRemoved extends CartActionState {}
