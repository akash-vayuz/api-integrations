
import 'package:flutter/material.dart';

class UserForm extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController usernameController;
  final TextEditingController emailController;
  final TextEditingController phoneController;
  final TextEditingController websiteController;

  final TextEditingController streetController;
  final TextEditingController suiteController;
  final TextEditingController cityController;
  final TextEditingController zipcodeController;

  final TextEditingController companyNameController;
  final TextEditingController catchPhraseController;
  final TextEditingController companyBsController;

  const UserForm({
    super.key,
    required this.nameController,
    required this.usernameController,
    required this.emailController,
    required this.phoneController,
    required this.websiteController,
    required this.streetController,
    required this.suiteController,
    required this.cityController,
    required this.zipcodeController,
    required this.companyNameController,
    required this.catchPhraseController,
    required this.companyBsController,
  });

  String? _required(
    String? value,
    String field,
  ) {
    if (value == null || value.trim().isEmpty) {
      return '$field is required';
    }

    return null;
  }

  String? _email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email is required';
    }

    final emailRegex = RegExp(
      r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
    );

    if (!emailRegex.hasMatch(value.trim())) {
      return 'Enter a valid email address';
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionTitle(
          icon: Icons.person_outline_rounded,
          title: 'Basic Information',
        ),

        const SizedBox(height: 16),

        TextFormField(
          controller: nameController,
          textInputAction: TextInputAction.next,
          decoration: const InputDecoration(
            labelText: 'Full Name',
            hintText: 'e.g. Leanne Graham',
            prefixIcon: Icon(
              Icons.person_outline_rounded,
            ),
          ),
          validator: (value) =>
              _required(value, 'Name'),
        ),

        const SizedBox(height: 16),

        TextFormField(
          controller: usernameController,
          textInputAction: TextInputAction.next,
          decoration: const InputDecoration(
            labelText: 'Username',
            hintText: 'e.g. Bret',
            prefixIcon: Icon(
              Icons.alternate_email_rounded,
            ),
          ),
          validator: (value) =>
              _required(value, 'Username'),
        ),

        const SizedBox(height: 16),

        TextFormField(
          controller: emailController,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          decoration: const InputDecoration(
            labelText: 'Email',
            hintText: 'e.g. hello@example.com',
            prefixIcon: Icon(
              Icons.email_outlined,
            ),
          ),
          validator: _email,
        ),

        const SizedBox(height: 16),

        TextFormField(
          controller: phoneController,
          keyboardType: TextInputType.phone,
          textInputAction: TextInputAction.next,
          decoration: const InputDecoration(
            labelText: 'Phone',
            hintText: 'Enter phone number',
            prefixIcon: Icon(
              Icons.phone_outlined,
            ),
          ),
          validator: (value) =>
              _required(value, 'Phone'),
        ),

        const SizedBox(height: 16),

        TextFormField(
          controller: websiteController,
          keyboardType: TextInputType.url,
          textInputAction: TextInputAction.next,
          decoration: const InputDecoration(
            labelText: 'Website',
            hintText: 'e.g. example.com',
            prefixIcon: Icon(
              Icons.language_rounded,
            ),
          ),
          validator: (value) =>
              _required(value, 'Website'),
        ),

        const SizedBox(height: 32),

        _SectionTitle(
          icon: Icons.location_on_outlined,
          title: 'Address',
        ),

        const SizedBox(height: 16),

        TextFormField(
          controller: streetController,
          textInputAction: TextInputAction.next,
          decoration: const InputDecoration(
            labelText: 'Street',
            hintText: 'Enter street',
            prefixIcon: Icon(
              Icons.signpost_outlined,
            ),
          ),
          validator: (value) =>
              _required(value, 'Street'),
        ),

        const SizedBox(height: 16),

        TextFormField(
          controller: suiteController,
          textInputAction: TextInputAction.next,
          decoration: const InputDecoration(
            labelText: 'Suite',
            hintText: 'Enter suite',
            prefixIcon: Icon(
              Icons.apartment_outlined,
            ),
          ),
          validator: (value) =>
              _required(value, 'Suite'),
        ),

        const SizedBox(height: 16),

        Row(
          children: [
            Expanded(
              child: TextFormField(
                controller: cityController,
                textInputAction:
                    TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'City',
                  hintText: 'City',
                ),
                validator: (value) =>
                    _required(value, 'City'),
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: TextFormField(
                controller: zipcodeController,
                textInputAction:
                    TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Zip Code',
                  hintText: 'Zip code',
                ),
                validator: (value) =>
                    _required(value, 'Zip code'),
              ),
            ),
          ],
        ),

        const SizedBox(height: 32),

        _SectionTitle(
          icon: Icons.business_outlined,
          title: 'Company',
        ),

        const SizedBox(height: 16),

        TextFormField(
          controller: companyNameController,
          textInputAction: TextInputAction.next,
          decoration: const InputDecoration(
            labelText: 'Company Name',
            hintText: 'Enter company name',
            prefixIcon: Icon(
              Icons.business_outlined,
            ),
          ),
          validator: (value) =>
              _required(value, 'Company name'),
        ),

        const SizedBox(height: 16),

        TextFormField(
          controller: catchPhraseController,
          textInputAction: TextInputAction.next,
          decoration: const InputDecoration(
            labelText: 'Catch Phrase',
            hintText: 'Enter company catch phrase',
            prefixIcon: Icon(
              Icons.format_quote_rounded,
            ),
          ),
          validator: (value) =>
              _required(value, 'Catch phrase'),
        ),

        const SizedBox(height: 16),

        TextFormField(
          controller: companyBsController,
          textInputAction: TextInputAction.done,
          decoration: const InputDecoration(
            labelText: 'Business',
            hintText: 'Enter business description',
            prefixIcon: Icon(
              Icons.work_outline_rounded,
            ),
          ),
          validator: (value) =>
              _required(value, 'Business'),
        ),
      ],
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
          color: Theme.of(context).colorScheme.primary,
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
