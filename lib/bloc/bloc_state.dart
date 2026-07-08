
import 'package:equatable/equatable.dart';
import 'package:mock_app/model/model_class.dart';

 abstract class ProductState {

}
 class ProductInitail extends ProductState{}
 class ProductLoading extends ProductState{}
  class ProductLoaded extends ProductState{
  final List<Product> products;
  ProductLoaded(this.products);
}
  class ProductError extends ProductState{
  final String message;
  ProductError(this.message);

  }

