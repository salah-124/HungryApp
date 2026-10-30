import 'package:hungry_app/core/network/api_services.dart';
import 'package:hungry_app/features/Home/data/product_model.dart';

class ProductRepo {
  ApiServices apiServices = ApiServices();

  //// Get All Products

  Future<List<ProductModel>> getProducts() async {
    try {
      final response = await apiServices.get('/products');
      return (response as List).map((e) => ProductModel.fromJson(e)).toList();
    } catch (e) {
      print(e.toString());
      return [];
    }
  }
}
