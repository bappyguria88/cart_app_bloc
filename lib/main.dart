import 'package:cart_app_bloc/product_list.dart';
import 'package:cart_app_bloc/product_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';

import 'bloc/bloc_controller_bloc.dart';

void main() async{

  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter(); // Hive init
  Hive.registerAdapter(HiveProductAdapter());

  await Hive.openBox<HiveProduct>('CartProducts');

  runApp(
    BlocProvider(
      create: (context) => ControllerBloc()..add(GetAllProducts()),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: MyProductPage(),
      ),
    ),
  );
}
