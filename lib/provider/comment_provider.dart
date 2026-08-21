
import 'package:api_integrations/core/network/api_exception.dart';
import 'package:api_integrations/modal/comment.dart';
import 'package:api_integrations/services/comment_services.dart';
import 'package:flutter/foundation.dart';



enum CommentStatus {
  initial,
  loading,
  success,
  empty,
  error,
}

class CommentProvider extends ChangeNotifier {
  final CommentService _service;

  CommentProvider(this._service);

  List<Comment> _comments = [];

  CommentStatus _status = CommentStatus.initial;

  String? _errorMessage;

  bool _isSubmitting = false;
  bool _isDeleting = false;

  List<Comment> get comments =>
      List.unmodifiable(_comments);

  CommentStatus get status => _status;

  String? get errorMessage => _errorMessage;

  bool get isSubmitting => _isSubmitting;

  bool get isDeleting => _isDeleting;

  Future<void> fetchComments() async {
    _status = CommentStatus.loading;
    _errorMessage = null;

    notifyListeners();

    try {
      final comments =
          await _service.getComments();

      _comments = comments;

      _status = _comments.isEmpty
          ? CommentStatus.empty
          : CommentStatus.success;
    } on ApiException catch (e) {
      _status = CommentStatus.error;
      _errorMessage = e.message;
    } catch (_) {
      _status = CommentStatus.error;
      _errorMessage =
          'Unable to load comments.';
    }

    notifyListeners();
  }

  Future<bool> createComment(
    Comment comment,
  ) async {
    _isSubmitting = true;
    _errorMessage = null;

    notifyListeners();

    try {
      final createdComment =
          await _service.createComment(comment);

      _comments.insert(0, createdComment);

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
      _errorMessage =
          'Failed to create comment.';

      notifyListeners();

      return false;
    }
  }

  Future<bool> updateComment(
    Comment comment,
  ) async {
    _isSubmitting = true;
    _errorMessage = null;

    notifyListeners();

    try {
      final updatedComment =
          await _service.updateComment(comment);

      final index = _comments.indexWhere(
        (item) => item.id == comment.id,
      );

      if (index != -1) {
        _comments[index] = updatedComment;
      }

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
      _errorMessage =
          'Failed to update comment.';

      notifyListeners();

      return false;
    }
  }

  Future<bool> deleteComment(int id) async {
    _isDeleting = true;
    _errorMessage = null;

    notifyListeners();

    try {
      await _service.deleteComment(id);

      _comments.removeWhere(
        (comment) => comment.id == id,
      );

      _isDeleting = false;

      _status = _comments.isEmpty
          ? CommentStatus.empty
          : CommentStatus.success;

      notifyListeners();

      return true;
    } on ApiException catch (e) {
      _isDeleting = false;
      _errorMessage = e.message;

      notifyListeners();

      return false;
    } catch (_) {
      _isDeleting = false;
      _errorMessage =
          'Failed to delete comment.';

      notifyListeners();

      return false;
    }
  }

  List<Comment> commentsForPost(int postId) {
    return _comments
        .where(
          (comment) => comment.postId == postId,
        )
        .toList();
  }
}
