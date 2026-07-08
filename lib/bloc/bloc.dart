import 'package:bloc/bloc.dart';
import '../repository/repository.dart';
import 'bloc_event.dart';
import 'bloc_state.dart';

class ProductBloc extends Bloc<ProductEvent,ProductState>{

   ProductRepository repository;

   ProductBloc(this.repository) : super(ProductInitail()){
     on<ProductEvent>((event, emit)async{
       emit(ProductLoading());
       try{
         final products = await repository.fetchProducts();
         emit(ProductLoaded(products));
       }catch (e){
         emit(ProductError(e.toString()));
       }
     });
   }
}