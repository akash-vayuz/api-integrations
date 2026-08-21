import 'package:api_integrations/components/delete_confirmation_dialog.dart';
import 'package:api_integrations/modal/post.dart';
import 'package:api_integrations/provider/post_provider.dart';
import 'package:api_integrations/veiw/posts/edit_post_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_theme.dart';


class PostDetailScreen extends StatelessWidget {
  final Post post;

  const PostDetailScreen({
    super.key,
    required this.post,
  });

  Future<void> _deletePost(BuildContext context) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (_) => const DeleteConfirmationDialog(
        title: 'Delete Post?',
        message:
            'Are you sure you want to delete this post? '
            'This action cannot be undone.',
      ),
    );

    if (shouldDelete != true || !context.mounted) {
      return;
    }

    final provider = context.read<PostProvider>();

    final success = await provider.deletePost(post.id!);

    if (!context.mounted) {
      return;
    }

    if (success) {
      Navigator.pop(context, true);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Post deleted successfully'),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to delete post'),
        ),
      );
    }
  }

  Future<void> _editPost(BuildContext context) async {
    final updated = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => EditPostScreen(post: post),
      ),
    );

    if (updated == true && context.mounted) {
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Post Details'),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _PostHeader(post: post),

              const SizedBox(height: 28),

              const Divider(),

              const SizedBox(height: 28),

              _SectionTitle(
                icon: Icons.article_outlined,
                title: 'Content',
              ),

              const SizedBox(height: 14),

              Text(
                post.body,
                style: Theme.of(context)
                    .textTheme
                    .bodyLarge
                    ?.copyWith(
                      color: AppTheme.textSecondary,
                      height: 1.7,
                    ),
              ),

              const SizedBox(height: 32),

              const Divider(),

              const SizedBox(height: 24),

              _PostMetadata(post: post),

              const SizedBox(height: 36),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => _editPost(context),
                      icon: const Icon(
                        Icons.edit_outlined,
                      ),
                      label: const Text('Edit'),
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: FilledButton.icon(
                      onPressed: () => _deletePost(context),
                      style: FilledButton.styleFrom(
                        backgroundColor: AppTheme.error,
                        foregroundColor: Colors.white,
                      ),
                      icon: const Icon(
                        Icons.delete_outline_rounded,
                      ),
                      label: const Text('Delete'),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}



class _PostHeader extends StatelessWidget {
  final Post post;

  const _PostHeader({
    required this.post,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: AppTheme.primaryLight,
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Icon(
            Icons.article_outlined,
            color: AppTheme.primary,
            size: 26,
          ),
        ),

        const SizedBox(width: 16),

        Expanded(
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Text(
                post.title,
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall
                    ?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppTheme.textPrimary,
                      height: 1.25,
                    ),
              ),

              const SizedBox(height: 10),

              _UserBadge(
                userId: post.userId,
              ),
            ],
          ),
        ),
      ],
    );
  }
}


class _UserBadge extends StatelessWidget {
  final int? userId;

  const _UserBadge({
    required this.userId,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: AppTheme.surfaceVariant,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.person_outline_rounded,
            size: 16,
            color: AppTheme.textMuted,
          ),

          const SizedBox(width: 6),

          Text(
            'User #${userId ?? '-'}',
            style: const TextStyle(
              color: AppTheme.textSecondary,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}


class _SectionTitle extends StatelessWidget {
  final IconData icon;
  final String title;

  const _SectionTitle({
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          size: 20,
          color: AppTheme.primary,
        ),

        const SizedBox(width: 8),

        Text(
          title,
          style: Theme.of(context)
              .textTheme
              .titleMedium
              ?.copyWith(
                fontWeight: FontWeight.w700,
              ),
        ),
      ],
    );
  }
}


class _PostMetadata extends StatelessWidget {
  final Post post;

  const _PostMetadata({
    required this.post,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surfaceVariant,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: AppTheme.border,
        ),
      ),
      child: Column(
        children: [
          _MetadataRow(
            icon: Icons.tag_rounded,
            label: 'Post ID',
            value: '${post.id ?? '-'}',
          ),

          const SizedBox(height: 14),

          _MetadataRow(
            icon: Icons.person_outline_rounded,
            label: 'User ID',
            value: '${post.userId ?? '-'}',
          ),
        ],
      ),
    );
  }
}

class _MetadataRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _MetadataRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          size: 18,
          color: AppTheme.textMuted,
        ),

        const SizedBox(width: 10),

        Text(
          label,
          style: const TextStyle(
            color: AppTheme.textSecondary,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),

        const Spacer(),

        Text(
          value,
          style: const TextStyle(
            color: AppTheme.textPrimary,
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
