
import 'package:api_integrations/modal/address.dart';
import 'package:api_integrations/modal/company.dart';
import 'package:api_integrations/modal/user.dart';
import 'package:api_integrations/provider/user_provider.dart';
import 'package:api_integrations/veiw/users/widget/users_form.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


class EditUserScreen extends StatefulWidget {
  final User user;

  const EditUserScreen({
    super.key,
    required this.user,
  });

  @override
  State<EditUserScreen> createState() =>
      _EditUserScreenState();
}

class _EditUserScreenState
    extends State<EditUserScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _usernameController;
  late final TextEditingController _emailController;
  late final TextEditingController _phoneController;
  late final TextEditingController _websiteController;

  late final TextEditingController _streetController;
  late final TextEditingController _suiteController;
  late final TextEditingController _cityController;
  late final TextEditingController _zipcodeController;

  late final TextEditingController
      _companyNameController;

  late final TextEditingController
      _catchPhraseController;

  late final TextEditingController
      _companyBsController;

  @override
  void initState() {
    super.initState();

    final user = widget.user;

    _nameController =
        TextEditingController(text: user.name);

    _usernameController =
        TextEditingController(text: user.username);

    _emailController =
        TextEditingController(text: user.email);

    _phoneController =
        TextEditingController(text: user.phone);

    _websiteController =
        TextEditingController(text: user.website);

    _streetController =
        TextEditingController(
      text: user.address.street,
    );

    _suiteController =
        TextEditingController(
      text: user.address.suite,
    );

    _cityController =
        TextEditingController(
      text: user.address.city,
    );

    _zipcodeController =
        TextEditingController(
      text: user.address.zipcode,
    );

    _companyNameController =
        TextEditingController(
      text: user.company.name,
    );

    _catchPhraseController =
        TextEditingController(
      text: user.company.catchPhrase,
    );

    _companyBsController =
        TextEditingController(
      text: user.company.bs,
    );
  }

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

  Future<void> _updateUser() async {
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) {
      return;
    }

    final oldUser = widget.user;

    final updatedUser = User(
      id: oldUser.id,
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
        geo: oldUser.address.geo,
      ),
      company: Company(
        name: _companyNameController.text.trim(),
        catchPhrase:
            _catchPhraseController.text.trim(),
        bs: _companyBsController.text.trim(),
      ),
    );

    final provider = context.read<UserProvider>();

    final success =
        await provider.updateUser(updatedUser);

    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'User updated successfully',
          ),
        ),
      );

      Navigator.pop(context, true);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            provider.errorMessage ??
                'Failed to update user.',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit User'),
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
                    const _EditHeader(),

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
                                : _updateUser,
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
                                Icons.save_outlined,
                              ),
                        label: Text(
                          provider.isSubmitting
                              ? 'Updating...'
                              : 'Update User',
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

class _EditHeader extends StatelessWidget {
  const _EditHeader();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Theme.of(context)
            .colorScheme
            .primary
            .withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Row(
        children: [
          Icon(
            Icons.edit_outlined,
            size: 30,
          ),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              'Update the user information below.',
            ),
          ),
        ],
      ),
    );
  }
}
