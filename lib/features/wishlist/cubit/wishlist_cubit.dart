import 'package:exam/data/cart_items.dart';
import 'package:exam/data/wishlist_items.dart';
import 'package:exam/features/model/model_itmes.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'wishlist_state.dart';

class WishlistCubit extends Cubit<WishlistState> {
  WishlistCubit() : super(WishlistInitial());

  void loadWishlist() {
    emit(WishlistLoading());
    emit(WishlistSuccess(wishlistItems: WishlistItems));
  }

  void removeFromWishlist(ProductDetails product) {
    WishlistItems.remove(product);
    emit(WishlistSuccess(wishlistItems: WishlistItems));
    emit(WishlistItemRemoved());
  }

  void addToCart(ProductDetails product) {
    CartItems.add(product);
    emit(WishlistItemAddedToCart());
  }
}
