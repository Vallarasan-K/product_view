
import 'package:mock_app/model/model_class.dart';

import '../api_service/api_service.dart';

class ProductRepository{

  final ApiService apiService = ApiService();
   Future<List<Product>> fetchProducts(){
     return apiService.getProducts();
   }
}