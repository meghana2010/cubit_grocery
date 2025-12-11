import 'package:exam/data/cart_items.dart';
import 'package:exam/data/product_data.dart';
import 'package:exam/data/wishlist_items.dart';
import 'package:exam/features/model/model_itmes.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());


  Future<void> loadHomeProducts() async {
    emit(HomeLoading());
    await Future.delayed(const Duration(milliseconds: 200));

    final products = GroceryData.grocerydata
        .map((e) => ProductDetails(
              id: e["id"],
              name: e["name"],
              price: e["price"],
              unit: e["unit"],
              image: e["image"],
            ))
        .toList();

    emit(HomeSuccess(products: products));
  }


  void addToWishlist(ProductDetails item) {
    WishlistItems.add(item);
    emit(HomeWishlistClicked());
  }


  void addToCart(ProductDetails item) {
    CartItems.add(item);
    emit(HomeCartClicked());
  }


  void goToWishlistPage() {
    emit(HomeWishlistNavigate());
  }

  void goToCartPage() {
    emit(HomeCartNavigate());
  }
}
