
import 'package:api_integrations/core/constants/api_constonats.dart';
import 'package:api_integrations/modal/user.dart';
import 'package:dio/dio.dart';

import '../core/network/api_exception.dart';
import '../core/network/dio_client.dart';


class UserService {
  final DioClient _dioClient;

  UserService(this._dioClient);

  Future<List<User>> getUsers() async {
    try {
      final response = await _dioClient.dio.get(
        ApiConstants.users,
      );

      final data = response.data as List<dynamic>;

      return data
          .map(
            (json) => User.fromJson(
              json as Map<String, dynamic>,
            ),
          )
          .toList();
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<User> getUser(int id) async {
    try {
      final response = await _dioClient.dio.get(
        '${ApiConstants.users}/$id',
      );

      return User.fromJson(
        response.data as Map<String, dynamic>,
      );
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<User> createUser(User user) async {
    try {
      final response = await _dioClient.dio.post(
        ApiConstants.users,
        data: user.toJson(),
      );

      return User.fromJson(
        response.data as Map<String, dynamic>,
      );
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<User> updateUser(User user) async {
    try {
      final response = await _dioClient.dio.put(
        '${ApiConstants.users}/${user.id}',
        data: user.toJson(),
      );

      return User.fromJson(
        response.data as Map<String, dynamic>,
      );
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  Future<void> deleteUser(int id) async {
    try {
      await _dioClient.dio.delete(
        '${ApiConstants.users}/$id',
      );
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }
}
