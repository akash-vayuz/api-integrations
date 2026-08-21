
import 'package:api_integrations/components/delete_confirmation_dialog.dart';
import 'package:api_integrations/core/theme/app_theme.dart';
import 'package:api_integrations/modal/user.dart';
import 'package:api_integrations/provider/user_provider.dart';
import 'package:api_integrations/veiw/users/edit_users_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';



class UserDetailScreen extends StatelessWidget {
  final User user;

  const UserDetailScreen({
    super.key,
    required this.user,
  });

  String _initials(String name) {
    final parts = name.trim().split(' ');

    if (parts.length >= 2) {
      return '${parts.first[0]}${parts.last[0]}'
          .toUpperCase();
    }

    return name.isNotEmpty
        ? name.substring(0, 1).toUpperCase()
        : '?';
  }

  Future<void> _deleteUser(
    BuildContext context,
  ) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (_) {
        return DeleteConfirmationDialog(
          title: 'Delete User?',
          message:
              'Are you sure you want to delete '
              '${user.name}? This action cannot be undone.',
        );
      },
    );

    if (shouldDelete != true || !context.mounted) {
      return;
    }

    final provider = context.read<UserProvider>();

    final success =
        await provider.deleteUser(user.id!);

    if (!context.mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'User deleted successfully',
          ),
        ),
      );

      Navigator.pop(context, true);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            provider.errorMessage ??
                'Failed to delete user.',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('User Details'),
        actions: [
          IconButton(
            tooltip: 'Edit user',
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => EditUserScreen(
                    user: user,
                  ),
                ),
              );
            },
            icon: const Icon(
              Icons.edit_outlined,
            ),
          ),

          IconButton(
            tooltip: 'Delete user',
            onPressed: () => _deleteUser(context),
            icon: const Icon(
              Icons.delete_outline_rounded,
            ),
          ),

          const SizedBox(width: 8),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          20,
          12,
          20,
          32,
        ),
        child: Column(
          children: [
            _ProfileHeader(
              user: user,
              initials: _initials(user.name),
            ),

            const SizedBox(height: 20),

            _InfoSection(
              title: 'Contact Information',
              icon: Icons.contact_mail_outlined,
              children: [
                _InfoTile(
                  icon: Icons.email_outlined,
                  label: 'Email',
                  value: user.email,
                ),
                _InfoTile(
                  icon: Icons.phone_outlined,
                  label: 'Phone',
                  value: user.phone,
                ),
                _InfoTile(
                  icon: Icons.language_rounded,
                  label: 'Website',
                  value: user.website,
                ),
              ],
            ),

            const SizedBox(height: 16),

            _InfoSection(
              title: 'Address',
              icon: Icons.location_on_outlined,
              children: [
                _InfoTile(
                  icon: Icons.signpost_outlined,
                  label: 'Street',
                  value: user.address.street,
                ),
                _InfoTile(
                  icon: Icons.apartment_outlined,
                  label: 'Suite',
                  value: user.address.suite,
                ),
                _InfoTile(
                  icon: Icons.location_city_outlined,
                  label: 'City',
                  value: user.address.city,
                ),
                _InfoTile(
                  icon: Icons.markunread_mailbox_outlined,
                  label: 'Zip Code',
                  value: user.address.zipcode,
                ),
              ],
            ),

            const SizedBox(height: 16),

            _InfoSection(
              title: 'Company',
              icon: Icons.business_outlined,
              children: [
                _InfoTile(
                  icon: Icons.business_center_outlined,
                  label: 'Company',
                  value: user.company.name,
                ),
                _InfoTile(
                  icon: Icons.format_quote_rounded,
                  label: 'Catch Phrase',
                  value: user.company.catchPhrase,
                ),
                _InfoTile(
                  icon: Icons.work_outline_rounded,
                  label: 'Business',
                  value: user.company.bs,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  final User user;
  final String initials;

  const _ProfileHeader({
    required this.user,
    required this.initials,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            AppTheme.userColor,
            AppTheme.primaryDark,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Container(
            width: 82,
            height: 82,
            decoration: BoxDecoration(
              color: Colors.white.withValues(
                alpha: 0.15,
              ),
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white.withValues(
                  alpha: 0.3,
                ),
                width: 2,
              ),
            ),
            child: Center(
              child: Text(
                initials,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),

          const SizedBox(height: 14),

          Text(
            user.name,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w800,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            '@${user.username}',
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 14,
            ),
          ),

          const SizedBox(height: 14),

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: Colors.white.withValues(
                alpha: 0.12,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'User #${user.id ?? '-'}',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoSection extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<Widget> children;

  const _InfoSection({
    required this.title,
    required this.icon,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppTheme.border,
        ),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              16,
              16,
              16,
              12,
            ),
            child: Row(
              children: [
                Icon(
                  icon,
                  size: 19,
                  color: Theme.of(context)
                      .colorScheme
                      .primary,
                ),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: Theme.of(context)
                      .textTheme
                      .titleSmall
                      ?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ],
            ),
          ),

          const Divider(height: 1),

          ...children,
        ],
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 13,
      ),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            size: 18,
            color: AppTheme.textMuted,
          ),

          const SizedBox(width: 12),

          SizedBox(
            width: 90,
            child: Text(
              label,
              style: const TextStyle(
                color: AppTheme.textMuted,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          const SizedBox(width: 8),

          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: AppTheme.textPrimary,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
