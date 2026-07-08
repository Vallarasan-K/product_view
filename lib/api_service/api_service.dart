import 'dart:convert';
import 'package:mock_app/model/model_class.dart';
import 'package:http/http.dart' as http;

class ApiService{

  final String Url = "https://fakestoreapi.com/products";

  Future<List<Product>> getProducts()async{

    final  response = await http.get(Uri.parse(Url));

    if(response.statusCode == 200){
      List data  = jsonDecode(response.body);
      return data.map((e) => Product.fromJson(e) ).toList();
    }else{
      throw Exception("Faild Loading Products");
    }
  }

}