import 'package:api_integrations/core/constants/api_constonats.dart';
import 'package:api_integrations/modal/post.dart';
import 'package:dio/dio.dart';

import '../core/network/api_exception.dart';
import '../core/network/dio_client.dart';

class PostService {
  final DioClient _dioClient;

  PostService(this._dioClient);

  Future<List<Post>> getPosts() async {
    try {
      final response = await _dioClient.dio.get(
        ApiConstants.posts,
      );

      final data = response.data as List<dynamic>;

      return data
          .map(
            (json) => Post.fromJson(
              json as Map<String, dynamic>,
            ),
          )
          .toList();
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<Post> getPost(int id) async {
    try {
      final response = await _dioClient.dio.get(
        '${ApiConstants.posts}/$id',
      );

      return Post.fromJson(
        response.data as Map<String, dynamic>,
      );
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<Post> createPost(Post post) async {
    try {
      final response = await _dioClient.dio.post(
        ApiConstants.posts,
        data: post.toJson(),
      );

      return Post.fromJson(
        response.data as Map<String, dynamic>,
      );
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<Post> updatePost(Post post) async {
    try {
      final response = await _dioClient.dio.put(
        '${ApiConstants.posts}/${post.id}',
        data: post.toJson(),
      );

      return Post.fromJson(
        response.data as Map<String, dynamic>,
      );
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<void> deletePost(int id) async {
    try {
      await _dioClient.dio.delete(
        '${ApiConstants.posts}/$id',
      );
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }
}
