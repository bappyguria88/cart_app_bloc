part of 'bloc_controller_bloc.dart';

@immutable
sealed class ControllerEvent {}
class GetAllProducts extends ControllerEvent{}
class AddToCart extends ControllerEvent{
   late Product product;
  AddToCart({required this.product});
}

class GetCartProducts extends ControllerEvent{}


class RemoveFromCart extends ControllerEvent{
  final Product product;
  RemoveFromCart({required this.product});
}