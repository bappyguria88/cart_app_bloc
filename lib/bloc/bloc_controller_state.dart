part of 'bloc_controller_bloc.dart';

@immutable
sealed class ControllerState {}

 class ControllerInitial extends ControllerState {}
 class ProductUpdated extends ControllerState{
   List<Product> products;
  ProductUpdated({required this.products});
}
 class Lodding extends ControllerState{}

class CartUpdated extends ControllerState{
  List<HiveProduct> cartProducts;
  CartUpdated({required this.cartProducts});
}
