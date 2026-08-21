
import 'package:api_integrations/core/constants/api_constonats.dart';
import 'package:api_integrations/core/network/api_exception.dart';
import 'package:api_integrations/core/network/dio_client.dart';
import 'package:api_integrations/modal/todo.dart';
import 'package:dio/dio.dart';



class TodoService {
  final DioClient _dioClient;

  TodoService(this._dioClient);

  Future<List<Todo>> getTodos() async {
    try {
      final response = await _dioClient.dio.get(
        ApiConstants.todos,
      );

      final data = response.data as List<dynamic>;

      return data
          .map(
            (json) => Todo.fromJson(
              json as Map<String, dynamic>,
            ),
          )
          .toList();
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<Todo> getTodo(int id) async {
    try {
      final response = await _dioClient.dio.get(
        '${ApiConstants.todos}/$id',
      );

      return Todo.fromJson(
        response.data as Map<String, dynamic>,
      );
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<Todo> createTodo(Todo todo) async {
    try {
      final response = await _dioClient.dio.post(
        ApiConstants.todos,
        data: todo.toJson(),
      );

      return Todo.fromJson(
        response.data as Map<String, dynamic>,
      );
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<Todo> updateTodo(Todo todo) async {
    try {
      final response = await _dioClient.dio.put(
        '${ApiConstants.todos}/${todo.id}',
        data: todo.toJson(),
      );

      return Todo.fromJson(
        response.data as Map<String, dynamic>,
      );
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<void> deleteTodo(int id) async {
    try {
      await _dioClient.dio.delete(
        '${ApiConstants.todos}/$id',
      );
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }
}
