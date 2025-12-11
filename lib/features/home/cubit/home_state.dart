import 'package:exam/features/model/model_itmes.dart';
import 'package:meta/meta.dart';


@immutable
abstract class HomeState {}

@immutable
abstract class HomeActionState extends HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeSuccess extends HomeState {
  final List<ProductDetails> products;
  HomeSuccess({required this.products});
}

class HomeFailure extends HomeState {}


class HomeWishlistNavigate extends HomeActionState {}

class HomeCartNavigate extends HomeActionState {}

class HomeWishlistClicked extends HomeActionState {}

class HomeCartClicked extends HomeActionState {}
