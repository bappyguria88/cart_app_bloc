import 'package:cart_app_bloc/bloc/bloc_controller_bloc.dart';
import 'package:cart_app_bloc/product_detals.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'cart_screen.dart';

class MyProductPage extends StatefulWidget {
  const MyProductPage({super.key});

  @override
  State<MyProductPage> createState() => _MyProductPageState();
}

class _MyProductPageState extends State<MyProductPage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<ControllerBloc>().add(GetAllProducts());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Product List'),
        actions: [
          IconButton(
            onPressed: () {
              context.read<ControllerBloc>().add(GetAllProducts());
            },
            icon: Icon(Icons.refresh),
          ),
          IconButton(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context)=>CartScreen()));
            },
            icon: Icon(Icons.shopping_bag),
          ),
        ],
      ),
      body: BlocBuilder<ControllerBloc, ControllerState>(
        builder: (context, state) {
          if (state is ProductUpdated) {
            return GridView.builder(
              itemCount: state.products.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                childAspectRatio: 0.7, // Card-এর width:height ratio adjust করা
              ),
              itemBuilder: (context, index) {
                final product = state.products[index];
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: GestureDetector(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>ProductDetailsPage(product: product)));
                    },
                    child: Card(
                      elevation: 3,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Center(
                                child: Image.network(
                                  product.image,
                                  fit: BoxFit
                                      .contain, // Image পুরো available space এ fit হবে
                                ),
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              product.title,
                              maxLines: 1, // Text overflow control
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            SizedBox(height: 4),
                            Text(
                              "\$${product.price}",
                              style: TextStyle(color: Colors.green),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            );
          } else if (state is Lodding) {
            return Center(child: CircularProgressIndicator());
          }
          return Center(child: Text('Error Product List'));
        },
      ),
    );
  }
}
