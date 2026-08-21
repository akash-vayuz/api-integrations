import 'package:api_integrations/modal/post.dart';
import 'package:api_integrations/services/post_services.dart';
import 'package:flutter/foundation.dart';

import '../core/network/api_exception.dart';

enum PostStatus { initial, loading, success, empty, error }

class PostProvider extends ChangeNotifier {
  final PostService _service;

  PostProvider(this._service);

  List<Post> _posts = [];

  PostStatus _status = PostStatus.initial;

  String? _errorMessage;

  bool _isSubmitting = false;
  bool _isDeleting = false;

  List<Post> get posts => List.unmodifiable(_posts);

  PostStatus get status => _status;

  String? get errorMessage => _errorMessage;

  bool get isSubmitting => _isSubmitting;

  bool get isDeleting => _isDeleting;

  Future<void> fetchPosts() async {
    _status = PostStatus.loading;
    _errorMessage = null;

    notifyListeners();

    try {
      final posts = await _service.getPosts();

      _posts = posts;

      _status = _posts.isEmpty ? PostStatus.empty : PostStatus.success;
    } on ApiException catch (e) {
      _status = PostStatus.error;
      _errorMessage = e.message;
    } catch (_) {
      _status = PostStatus.error;
      _errorMessage = 'Unable to load posts.';
    }

    notifyListeners();
  }

  Future<bool> createPost(Post post) async {
    _isSubmitting = true;
    _errorMessage = null;

    notifyListeners();

    try {
      final createdPost = await _service.createPost(post);

      _posts.insert(0, createdPost);

      _isSubmitting = false;

      notifyListeners();

      return true;
    } on ApiException catch (e) {
      _isSubmitting = false;
      _errorMessage = e.message;

      notifyListeners();

      return false;
    } catch (_) {
      _isSubmitting = false;
      _errorMessage = 'Failed to create post.';

      notifyListeners();

      return false;
    }
  }

  Future<bool> updatePost(Post post) async {
    _isSubmitting = true;
    notifyListeners();

    try {
      final updatedPost = await _service.updatePost(post);

      final index = _posts.indexWhere((item) => item.id == post.id);

      if (index != -1) {
        _posts[index] = updatedPost;
      }

      _isSubmitting = false;

      notifyListeners();

      return true;
    } catch (_) {
      _isSubmitting = false;

      notifyListeners();

      return false;
    }
  }

  Future<bool> deletePost(int id) async {
    _isDeleting = true;
    notifyListeners();

    try {
      await _service.deletePost(id);

      _posts.removeWhere((post) => post.id == id);

      _isDeleting = false;

      _status = _posts.isEmpty ? PostStatus.empty : PostStatus.success;

      notifyListeners();

      return true;
    } catch (_) {
      _isDeleting = false;

      notifyListeners();

      return false;
    }
  }
}
