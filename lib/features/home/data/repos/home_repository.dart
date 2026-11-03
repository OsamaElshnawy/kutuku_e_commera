import 'package:kutuku_e_commera/core/api/dio_client.dart';
import 'package:kutuku_e_commera/features/home/data/models/product_model.dart';

class HomeRepository {
  final DioClient _dioClient;
  HomeRepository(this._dioClient);
  // جلب قائمة المنتجات
  Future<List<ProductModel>> getProducts() async {
    final response = await _dioClient.get('/products');
    final List<dynamic> data = response.data;
    return data.map((json) => ProductModel.fromJson(json)).toList();
  }

  // جلب قائمة الأقسام كنصوص
  Future<List<String>> getCategories() async {
    final response = await _dioClient.get('products/categories');
    final List<dynamic> data = response.data;
    return data.map((item) => item.toString()).toList();
  }
}
