
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mock_app/bloc/bloc.dart';
import 'package:mock_app/bloc/bloc_state.dart';

class ProductScreen extends StatelessWidget {
  const ProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Products"),),
      body: BlocBuilder<ProductBloc,ProductState>(
        builder: (context,state){
          if(state is ProductLoading){
            return CircularProgressIndicator();
          }
          if(state is ProductLoaded){
            return ListView.builder(
              itemCount: state
                .products.length,
                itemBuilder: (context,index){
              final product= state.products[index];
              return Card(
                child: ListTile(
                  leading: Image.network(product.image,width: 50,),
                  title: Text(product.title),
                  subtitle: Text("\$${product.price}"),

                ),
              );
            });
          }
          if(state is ProductError){
          }
          return SizedBox();
        },
      ),
    );

  }
}
