import 'package:cart_app_bloc/product_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';

import 'bloc/bloc_controller_bloc.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    var cartBox = Hive.box<HiveProduct>('CartProducts');
    return Scaffold(
      body: BlocBuilder<ControllerBloc, ControllerState>(
        builder: (context, state) {
          if (state is CartUpdated) {
            return ListView.builder(
              itemCount: state.cartProducts.length,
              itemBuilder: (context, index) {
                return Card(
                  child: ListTile(
                    onLongPress: () {
                      setState(() {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Item Deleated')),
                        );
                      });
                    },
                    title: Text(
                      state.cartProducts[index].title,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${state.cartProducts[index].price}',
                          style: const TextStyle(fontSize: 18),
                        ),
                        Row(
                          children: [
                            IconButton(
                              onPressed: () {},
                              icon: const Icon(Icons.remove),
                            ),
                            Text(''),
                            IconButton(
                              onPressed: () {},
                              icon: const Icon(Icons.add),
                            ),
                          ],
                        ),
                      ],
                    ),
                    trailing: Image.network(
                      state.cartProducts[index].image,
                      width: 100,
                    ),
                  ),
                );
              },
            );
          }

          return Center(child: Text("Cart List Error"));
        },
      ),
    );
  }
}
