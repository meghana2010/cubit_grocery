import 'package:exam/features/model/model_itmes.dart';
import 'package:meta/meta.dart';


@immutable
abstract class WishlistState {}

@immutable
abstract class WishlistActionState extends WishlistState {}

class WishlistInitial extends WishlistState {}

class WishlistLoading extends WishlistState {}

class WishlistSuccess extends WishlistState {
  final List<ProductDetails> wishlistItems;
  WishlistSuccess({required this.wishlistItems});
}

class WishlistItemRemoved extends WishlistActionState {}

class WishlistItemAddedToCart extends WishlistActionState {}
