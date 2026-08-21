import 'package:api_integrations/core/constants/api_constonats.dart';
import 'package:api_integrations/core/network/api_exception.dart';
import 'package:api_integrations/core/network/dio_client.dart';
import 'package:api_integrations/modal/product_category.dart';
import 'package:api_integrations/modal/product.dart';
import 'package:api_integrations/modal/product_response.dart';
import 'package:dio/dio.dart';

class ProductService {
  final ProductApi api;

  ProductService(this.api);

  Future<ProductResponse> getProducts({
    int limit = 20,
    int skip = 0,
    List<String>? select,
    String? sortBy,
    String? order,
  }) async {
    try {
      final response = await api.dio.get(
        ApiConstants.products,
        queryParameters: {
          'limit': limit,
          'skip': skip,

          if (select != null && select.isNotEmpty) 'select': select.join(','),

          if (sortBy != null && sortBy.isNotEmpty) 'sortBy': sortBy,

          if (order != null && order.isNotEmpty) 'order': order,
        },
      );

      return ProductResponse.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  // ---------------------------------------------------------------------------
  // GET SINGLE PRODUCT
  // ---------------------------------------------------------------------------

  Future<Product> getProduct(int id) async {
    try {
      final response = await api.dio.get('${ApiConstants.products}/$id');

      return Product.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  // ---------------------------------------------------------------------------
  // SEARCH PRODUCTS
  // ---------------------------------------------------------------------------

  Future<ProductResponse> searchProducts({
    required String query,
    int limit = 20,
    int skip = 0,
    List<String>? select,
    String? sortBy,
    String? order,
  }) async {
    try {
      final response = await api.dio.get(
        '${ApiConstants.products}/search',
        queryParameters: {
          'q': query,
          'limit': limit,
          'skip': skip,

          if (select != null && select.isNotEmpty) 'select': select.join(','),

          if (sortBy != null && sortBy.isNotEmpty) 'sortBy': sortBy,

          if (order != null && order.isNotEmpty) 'order': order,
        },
      );

      return ProductResponse.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  // ---------------------------------------------------------------------------
  // GET PRODUCTS BY CATEGORY
  // ---------------------------------------------------------------------------

  Future<ProductResponse> getProductsByCategory({
    required String category,
    int limit = 20,
    int skip = 0,
    List<String>? select,
    String? sortBy,
    String? order,
  }) async {
    try {
      final response = await api.dio.get(
        '${ApiConstants.products}/category/$category',
        queryParameters: {
          'limit': limit,
          'skip': skip,

          if (select != null && select.isNotEmpty) 'select': select.join(','),

          if (sortBy != null && sortBy.isNotEmpty) 'sortBy': sortBy,

          if (order != null && order.isNotEmpty) 'order': order,
        },
      );

      return ProductResponse.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  // ---------------------------------------------------------------------------
  // GET CATEGORY LIST
  // ---------------------------------------------------------------------------

  Future<List<String>> getCategoryList() async {
    try {
      final response = await api.dio.get(
        '${ApiConstants.products}/category-list',
      );

      return (response.data as List<dynamic>)
          .map((category) => category.toString())
          .toList();
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  // ---------------------------------------------------------------------------
  // GET CATEGORY DETAILS
  // ---------------------------------------------------------------------------

  Future<List<ProductCategory>> getCategories() async {
    try {
      final response = await api.dio.get('${ApiConstants.products}/categories');

      return (response.data as List<dynamic>)
          .map((json) => ProductCategory.fromJson(json as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  // ---------------------------------------------------------------------------
  // CREATE PRODUCT
  // ---------------------------------------------------------------------------

  Future<Product> createProduct(Product product) async {
    try {
      final response = await api.dio.post(
        '${ApiConstants.products}/add',
        data: product.toJson(),
      );

      return Product.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  // ---------------------------------------------------------------------------
  // UPDATE PRODUCT - PUT
  // ---------------------------------------------------------------------------

  Future<Product> updateProduct(Product product) async {
    try {
      final data = product.toJson();
      data.remove('id');
      final response = await api.dio.put(
        '${ApiConstants.products}/${product.id}',
        data: data,
      );

      return Product.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  // ---------------------------------------------------------------------------
  // UPDATE PRODUCT - PATCH
  // ---------------------------------------------------------------------------

  Future<Product> patchProduct({
    required int id,
    required Map<String, dynamic> data,
  }) async {
    try {
      final response = await api.dio.patch(
        '${ApiConstants.products}/$id',
        data: data,
      );

      return Product.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  // ---------------------------------------------------------------------------
  // DELETE PRODUCT
  // ---------------------------------------------------------------------------

  Future<Product> deleteProduct(int id) async {
    try {
      final response = await api.dio.delete('${ApiConstants.products}/$id');

      return Product.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }
}
