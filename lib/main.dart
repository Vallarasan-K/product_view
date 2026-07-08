import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mock_app/bloc/bloc.dart';
import 'package:mock_app/repository/repository.dart';
import 'package:mock_app/screen/ui_screen.dart';

import 'bloc/bloc_event.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
    debugShowCheckedModeBanner: false,
      home: BlocProvider(

        create: (_) =>  ProductBloc(ProductRepository())..add(ProductEvent()),
        child:ProductScreen()
      )
    );
  }
}


