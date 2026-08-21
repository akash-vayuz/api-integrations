
import 'package:api_integrations/core/constants/api_constonats.dart';
import 'package:api_integrations/core/network/api_exception.dart';
import 'package:api_integrations/core/network/dio_client.dart';
import 'package:api_integrations/modal/comment.dart';
import 'package:dio/dio.dart';



class CommentService {
  final DioClient _dioClient;

  CommentService(this._dioClient);

  Future<List<Comment>> getComments() async {
    try {
      final response = await _dioClient.dio.get(
        ApiConstants.comments,
      );

      final data = response.data as List<dynamic>;

      return data
          .map(
            (json) => Comment.fromJson(
              json as Map<String, dynamic>,
            ),
          )
          .toList();
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<Comment> getComment(int id) async {
    try {
      final response = await _dioClient.dio.get(
        '${ApiConstants.comments}/$id',
      );

      return Comment.fromJson(
        response.data as Map<String, dynamic>,
      );
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<Comment> createComment(
    Comment comment,
  ) async {
    try {
      final response = await _dioClient.dio.post(
        ApiConstants.comments,
        data: comment.toJson(),
      );

      return Comment.fromJson(
        response.data as Map<String, dynamic>,
      );
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<Comment> updateComment(
    Comment comment,
  ) async {
    try {
      final response = await _dioClient.dio.put(
        '${ApiConstants.comments}/${comment.id}',
        data: comment.toJson(),
      );

      return Comment.fromJson(
        response.data as Map<String, dynamic>,
      );
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<void> deleteComment(int id) async {
    try {
      await _dioClient.dio.delete(
        '${ApiConstants.comments}/$id',
      );
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }
}
