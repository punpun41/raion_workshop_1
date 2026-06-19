import 'package:dio/dio.dart';
import 'package:raion_workshop_1/models/ProductModel.dart';

class ApiService {
  final Dio _dio = Dio(
      BaseOptions(
        baseUrl: 'https://fakestoreapi.com',
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
      )
  );

  Future<List<ProductModel>> getProducts() async {
      final response = await _dio.get('/products');
      final List data = response.data;
      return data.map((item) => ProductModel.fromJson(item)).toList();



  }
}


