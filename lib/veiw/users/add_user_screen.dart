
import 'package:api_integrations/core/theme/app_theme.dart';
import 'package:api_integrations/modal/address.dart';
import 'package:api_integrations/modal/company.dart';
import 'package:api_integrations/modal/user.dart';
import 'package:api_integrations/provider/user_provider.dart';
import 'package:api_integrations/veiw/users/widget/users_form.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


class AddUserScreen extends StatefulWidget {
  const AddUserScreen({super.key});

  @override
  State<AddUserScreen> createState() =>
      _AddUserScreenState();
}

class _AddUserScreenState
    extends State<AddUserScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _websiteController = TextEditingController();

  final _streetController = TextEditingController();
  final _suiteController = TextEditingController();
  final _cityController = TextEditingController();
  final _zipcodeController = TextEditingController();

  final _companyNameController =
      TextEditingController();
  final _catchPhraseController =
      TextEditingController();
  final _companyBsController =
      TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _usernameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _websiteController.dispose();

    _streetController.dispose();
    _suiteController.dispose();
    _cityController.dispose();
    _zipcodeController.dispose();

    _companyNameController.dispose();
    _catchPhraseController.dispose();
    _companyBsController.dispose();

    super.dispose();
  }

  Future<void> _createUser() async {
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) {
      return;
    }

    final user = User(
      name: _nameController.text.trim(),
      username: _usernameController.text.trim(),
      email: _emailController.text.trim(),
      phone: _phoneController.text.trim(),
      website: _websiteController.text.trim(),
      address: Address(
        street: _streetController.text.trim(),
        suite: _suiteController.text.trim(),
        city: _cityController.text.trim(),
        zipcode: _zipcodeController.text.trim(),
        geo: const Geo(
          lat: '0.0',
          lng: '0.0',
        ),
      ),
      company: Company(
        name: _companyNameController.text.trim(),
        catchPhrase:
            _catchPhraseController.text.trim(),
        bs: _companyBsController.text.trim(),
      ),
    );

    final provider = context.read<UserProvider>();

    final success = await provider.createUser(user);

    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'User created successfully',
          ),
        ),
      );

      Navigator.pop(context, true);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            provider.errorMessage ??
                'Failed to create user.',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create User'),
      ),
      body: SafeArea(
        child: Consumer<UserProvider>(
          builder: (context, provider, child) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    const _UserFormHeader(
                      icon: Icons.person_add_outlined,
                      title: 'Create a new user',
                      subtitle:
                          'Add user profile, address and company details.',
                    ),

                    const SizedBox(height: 28),

                    UserForm(
                      nameController: _nameController,
                      usernameController:
                          _usernameController,
                      emailController: _emailController,
                      phoneController: _phoneController,
                      websiteController:
                          _websiteController,
                      streetController:
                          _streetController,
                      suiteController:
                          _suiteController,
                      cityController:
                          _cityController,
                      zipcodeController:
                          _zipcodeController,
                      companyNameController:
                          _companyNameController,
                      catchPhraseController:
                          _catchPhraseController,
                      companyBsController:
                          _companyBsController,
                    ),

                    const SizedBox(height: 32),

                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed:
                            provider.isSubmitting
                                ? null
                                : _createUser,
                        icon: provider.isSubmitting
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child:
                                    CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Icon(
                                Icons.person_add_outlined,
                              ),
                        label: Text(
                          provider.isSubmitting
                              ? 'Creating...'
                              : 'Create User',
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed:
                            provider.isSubmitting
                                ? null
                                : () =>
                                    Navigator.pop(context),
                        child: const Text('Cancel'),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _UserFormHeader extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _UserFormHeader({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppTheme.userColor.withValues(
          alpha: 0.08,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: AppTheme.userColor,
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(
              icon,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: AppTheme.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
