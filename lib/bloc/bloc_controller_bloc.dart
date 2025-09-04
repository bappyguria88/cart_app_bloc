import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:http/http.dart' as http;
import 'package:meta/meta.dart';
import '../product_model.dart';
part 'bloc_controller_event.dart';
part 'bloc_controller_state.dart';

class ControllerBloc extends Bloc<ControllerEvent, ControllerState> {
  ControllerBloc() : super(ControllerInitial()) {
    var cartBox = Hive.box<HiveProduct>('CartProducts');

    on<GetAllProducts>((event, emit) async {
      emit(Lodding());
      try {
        List<Product> products = [];
        final response = await http.get(
          Uri.parse('https://fakestoreapi.com/products'),
        );
        print(response.body);
        if (response.statusCode == 200) {
          List<dynamic> decodedData = jsonDecode(response.body);
          for (var product in decodedData) {
            products.add(Product.fromJson(product));

          }
          emit(ProductUpdated(products: products));
        }
      } catch (e) {
        emit(ControllerInitial());
      }
    });
    on<AddToCart>((event, emit) {
      cartBox.add(
        HiveProduct(
          id: event.product.id,
          title: event.product.title,
          description: event.product.description,
          price: event.product.price,
          image: event.product.image,
          category: event.product.category,
        ),
      );
      emit(CartUpdated(cartProducts: cartBox.values.toList()));
    });
    on<GetCartProducts>((event, emit){
      final cartList = cartBox.values.toList();
      emit(CartUpdated(cartProducts: cartList));

    });
  }
}
