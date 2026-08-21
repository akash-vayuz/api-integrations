
import 'package:api_integrations/modal/dimensions.dart';
import 'package:api_integrations/modal/product.dart';
import 'package:api_integrations/modal/product_category.dart';
import 'package:api_integrations/modal/product_meta.dart';
import 'package:flutter/material.dart';



class ProductForm extends StatefulWidget {
  final Product? product;
  final List<ProductCategory> categories;
  final bool isLoadingCategories;
  final bool isSubmitting;

  final Future<void> Function(Product product) onSubmit;

  const ProductForm({
    super.key,
    this.product,
    required this.categories,
    this.isLoadingCategories = false,
    this.isSubmitting = false,
    required this.onSubmit,
  });

  bool get isEditing => product != null;

  @override
  State<ProductForm> createState() =>
      _ProductFormState();
}

class _ProductFormState
    extends State<ProductForm> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController
      _titleController;
  late final TextEditingController
      _descriptionController;
  late final TextEditingController
      _brandController;
  late final TextEditingController
      _priceController;
  late final TextEditingController
      _discountController;
  late final TextEditingController
      _stockController;
  late final TextEditingController
      _skuController;
  late final TextEditingController
      _weightController;
  late final TextEditingController
      _imageController;
  late final TextEditingController
      _warrantyController;
  late final TextEditingController
      _shippingController;
  late final TextEditingController
      _returnPolicyController;
  late final TextEditingController
      _minimumOrderController;

  String? _selectedCategory;

  @override
  void initState() {
    super.initState();

    final product = widget.product;

    _titleController = TextEditingController(
      text: product?.title ?? '',
    );

    _descriptionController =
        TextEditingController(
      text: product?.description ?? '',
    );

    _brandController = TextEditingController(
      text: product?.brand ?? '',
    );

    _priceController = TextEditingController(
      text: product?.price.toString() ?? '',
    );

    _discountController =
        TextEditingController(
      text: product?.discountPercentage
              .toString() ??
          '',
    );

    _stockController = TextEditingController(
      text: product?.stock.toString() ?? '',
    );

    _skuController = TextEditingController(
      text: product?.sku ?? '',
    );

    _weightController =
        TextEditingController(
      text: product?.weight.toString() ?? '',
    );

    _imageController = TextEditingController(
      text: product?.thumbnail ?? '',
    );

    _warrantyController =
        TextEditingController(
      text:
          product?.warrantyInformation ?? '',
    );

    _shippingController =
        TextEditingController(
      text:
          product?.shippingInformation ?? '',
    );

    _returnPolicyController =
        TextEditingController(
      text: product?.returnPolicy ?? '',
    );

    _minimumOrderController =
        TextEditingController(
      text:
          product?.minimumOrderQuantity
              .toString() ??
          '1',
    );

    _selectedCategory = product?.category;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _brandController.dispose();
    _priceController.dispose();
    _discountController.dispose();
    _stockController.dispose();
    _skuController.dispose();
    _weightController.dispose();
    _imageController.dispose();
    _warrantyController.dispose();
    _shippingController.dispose();
    _returnPolicyController.dispose();
    _minimumOrderController.dispose();

    super.dispose();
  }

  // ===========================================================================
  // SUBMIT
  // ===========================================================================

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) {
      return;
    }

    final category = _selectedCategory;

    if (category == null ||
        category.isEmpty) {
      _showError(
        'Please select a category.',
      );
      return;
    }

    final product = _buildProduct(
      category,
    );

    await widget.onSubmit(product);
  }

  // ===========================================================================
  // BUILD PRODUCT
  // ===========================================================================

  Product _buildProduct(
    String category,
  ) {
    final existingProduct = widget.product;

    final imageUrl =
        _imageController.text.trim();

    return Product(
      id: existingProduct?.id,

      title: _titleController.text.trim(),

      description:
          _descriptionController.text.trim(),

      category: category,

      price: double.parse(
        _priceController.text.trim(),
      ),

      discountPercentage:
          double.tryParse(
                _discountController.text
                    .trim(),
              ) ??
              0,

      // Keep existing rating during edit.
      // New products start at 0.
      rating: existingProduct?.rating ?? 0,

      stock: int.parse(
        _stockController.text.trim(),
      ),

      tags: existingProduct?.tags ?? const [],

      brand:
          _brandController.text.trim().isEmpty
              ? null
              : _brandController.text.trim(),

      sku: _skuController.text.trim(),

      weight:
          double.tryParse(
                _weightController.text.trim(),
              ) ??
              0,

      dimensions:
          existingProduct?.dimensions ??
              const Dimensions(
                width: 0,
                height: 0,
                depth: 0,
              ),

      warrantyInformation:
          _warrantyController.text.trim(),

      shippingInformation:
          _shippingController.text.trim(),

      availabilityStatus:
          _getAvailabilityStatus(),

      reviews:
          existingProduct?.reviews ?? const [],

      returnPolicy:
          _returnPolicyController.text.trim(),

      minimumOrderQuantity:
          int.tryParse(
                _minimumOrderController.text
                    .trim(),
              ) ??
              1,

      meta: existingProduct?.meta ??
          ProductMeta(
            createdAt: DateTime.now(),
            updatedAt: DateTime.now(),
            barcode: '',
            qrCode: '',
          ),

      images: imageUrl.isEmpty
          ? existingProduct?.images ??
              const []
          : [imageUrl],

      thumbnail: imageUrl.isEmpty
          ? existingProduct?.thumbnail ??
              ''
          : imageUrl,
    );
  }

  String _getAvailabilityStatus() {
    final stock =
        int.tryParse(
              _stockController.text.trim(),
            ) ??
            0;

    if (stock <= 0) {
      return 'Out of Stock';
    }

    if (stock <= 10) {
      return 'Low Stock';
    }

    return 'In Stock';
  }

  // ===========================================================================
  // ERROR
  // ===========================================================================

  void _showError(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(
      SnackBar(
        content: Text(message),
        behavior:
            SnackBarBehavior.floating,
      ),
    );
  }

  // ===========================================================================
  // BUILD
  // ===========================================================================

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding:
                  const EdgeInsets.fromLTRB(
                20,
                20,
                20,
                32,
              ),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  _buildHeader(),

                  const SizedBox(height: 24),

                  _buildBasicInformation(),

                  const SizedBox(height: 24),

                  _buildPricing(),

                  const SizedBox(height: 24),

                  _buildInventory(),

                  const SizedBox(height: 24),

                  _buildShipping(),

                  const SizedBox(height: 24),

                  _buildImage(),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),

          _buildBottomBar(),
        ],
      ),
    );
  }

  // ===========================================================================
  // HEADER
  // ===========================================================================

  Widget _buildHeader() {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        Text(
          widget.isEditing
              ? 'Edit Product'
              : 'Create a New Product',
          style: theme
              .textTheme
              .headlineSmall
              ?.copyWith(
                fontWeight:
                    FontWeight.w800,
              ),
        ),
        const SizedBox(height: 6),
        Text(
          widget.isEditing
              ? 'Update the product information below.'
              : 'Enter the product information below.',
          style: theme.textTheme.bodyMedium
              ?.copyWith(
            color: theme.colorScheme
                .onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  // ===========================================================================
  // BASIC INFORMATION
  // ===========================================================================

  Widget _buildBasicInformation() {
    return _FormSection(
      title: 'Basic Information',
      icon: Icons.inventory_2_outlined,
      children: [
        _buildTextField(
          controller: _titleController,
          label: 'Product Title',
          hint: 'Enter product title',
          prefixIcon:
              Icons.title_rounded,
          validator: _requiredValidator,
        ),

        const SizedBox(height: 16),

        _buildTextField(
          controller:
              _descriptionController,
          label: 'Description',
          hint: 'Enter product description',
          prefixIcon:
              Icons.description_outlined,
          maxLines: 4,
          validator: _requiredValidator,
        ),

        const SizedBox(height: 16),

        _buildCategoryDropdown(),

        const SizedBox(height: 16),

        _buildTextField(
          controller: _brandController,
          label: 'Brand',
          hint: 'e.g. Apple, Samsung',
          prefixIcon:
              Icons.business_outlined,
        ),

        const SizedBox(height: 16),

        _buildTextField(
          controller: _skuController,
          label: 'SKU',
          hint: 'Enter SKU',
          prefixIcon:
              Icons.qr_code_2_rounded,
          validator: _requiredValidator,
        ),
      ],
    );
  }

  // ===========================================================================
  // CATEGORY
  // ===========================================================================

  Widget _buildCategoryDropdown() {
    return DropdownButtonFormField<String>(
      initialValue: _selectedCategory,
      isExpanded: true,
      decoration: const InputDecoration(
        labelText: 'Category',
        hintText: 'Select category',
        prefixIcon: Icon(
          Icons.category_outlined,
        ),
      ),
      items: widget.categories
          .map(
            (ProductCategory category) {
              return DropdownMenuItem<String>(
                value: category.slug,
                child: Text(
                  category.name,
                ),
              );
            },
          )
          .toList(),
      onChanged:
          widget.isLoadingCategories
              ? null
              : (value) {
                  setState(() {
                    _selectedCategory =
                        value;
                  });
                },
      validator: (value) {
        if (value == null ||
            value.isEmpty) {
          return 'Please select a category';
        }

        return null;
      },
    );
  }

  // ===========================================================================
  // PRICING
  // ===========================================================================

  Widget _buildPricing() {
    return _FormSection(
      title: 'Pricing',
      icon: Icons.attach_money_rounded,
      children: [
        Row(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Expanded(
              child: _buildTextField(
                controller:
                    _priceController,
                label: 'Price',
                hint: '0.00',
                prefixIcon:
                    Icons.attach_money_rounded,
                keyboardType:
                    const TextInputType
                        .numberWithOptions(
                  decimal: true,
                ),
                validator:
                    _priceValidator,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildTextField(
                controller:
                    _discountController,
                label: 'Discount %',
                hint: '0',
                prefixIcon:
                    Icons.percent_rounded,
                keyboardType:
                    const TextInputType
                        .numberWithOptions(
                  decimal: true,
                ),
                validator:
                    _discountValidator,
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ===========================================================================
  // INVENTORY
  // ===========================================================================

  Widget _buildInventory() {
    return _FormSection(
      title: 'Inventory',
      icon: Icons.warehouse_outlined,
      children: [
        Row(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Expanded(
              child: _buildTextField(
                controller:
                    _stockController,
                label: 'Stock',
                hint: '0',
                prefixIcon:
                    Icons.inventory_outlined,
                keyboardType:
                    TextInputType.number,
                validator:
                    _integerValidator,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildTextField(
                controller:
                    _minimumOrderController,
                label: 'Min. Order',
                hint: '1',
                prefixIcon:
                    Icons.shopping_cart_outlined,
                keyboardType:
                    TextInputType.number,
                validator:
                    _integerValidator,
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),

        _buildTextField(
          controller: _weightController,
          label: 'Weight (g)',
          hint: '0',
          prefixIcon:
              Icons.scale_outlined,
          keyboardType:
              const TextInputType
                  .numberWithOptions(
            decimal: true,
          ),
          validator:
              _optionalNumberValidator,
        ),
      ],
    );
  }

  // ===========================================================================
  // SHIPPING
  // ===========================================================================

  Widget _buildShipping() {
    return _FormSection(
      title: 'Shipping & Returns',
      icon:
          Icons.local_shipping_outlined,
      children: [
        _buildTextField(
          controller:
              _shippingController,
          label: 'Shipping Information',
          hint:
              'e.g. Ships in 3-5 business days',
          prefixIcon:
              Icons.local_shipping_outlined,
          validator:
              _requiredValidator,
        ),

        const SizedBox(height: 16),

        _buildTextField(
          controller:
              _warrantyController,
          label: 'Warranty Information',
          hint:
              'e.g. 1 year warranty',
          prefixIcon:
              Icons.verified_outlined,
          validator:
              _requiredValidator,
        ),

        const SizedBox(height: 16),

        _buildTextField(
          controller:
              _returnPolicyController,
          label: 'Return Policy',
          hint:
              'e.g. 30 days return policy',
          prefixIcon:
              Icons.assignment_return_outlined,
          validator:
              _requiredValidator,
        ),
      ],
    );
  }

  // ===========================================================================
  // IMAGE
  // ===========================================================================

  Widget _buildImage() {
    return _FormSection(
      title: 'Product Image',
      icon: Icons.image_outlined,
      children: [
        _buildTextField(
          controller: _imageController,
          label: 'Image URL',
          hint:
              'https://example.com/image.jpg',
          prefixIcon:
              Icons.link_rounded,
          keyboardType:
              TextInputType.url,
          validator: _urlValidator,
        ),

        const SizedBox(height: 10),

        Text(
          'Use a publicly accessible image URL.',
          style: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(
                color: Theme.of(context)
                    .colorScheme
                    .onSurfaceVariant,
              ),
        ),

        const SizedBox(height: 16),

        ValueListenableBuilder<
            TextEditingValue>(
          valueListenable:
              _imageController,
          builder: (
            context,
            value,
            child,
          ) {
            if (value.text.trim().isEmpty) {
              return const SizedBox.shrink();
            }

            return _ImagePreview(
              imageUrl: value.text.trim(),
            );
          },
        ),
      ],
    );
  }

  // ===========================================================================
  // BOTTOM BAR
  // ===========================================================================

  Widget _buildBottomBar() {
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(
          20,
          12,
          20,
          12,
        ),
        decoration: BoxDecoration(
          color: Theme.of(context)
              .colorScheme
              .surface,
          border: Border(
            top: BorderSide(
              color: Theme.of(context)
                  .colorScheme
                  .outlineVariant,
            ),
          ),
        ),
        child: SizedBox(
          width: double.infinity,
          height: 52,
          child: FilledButton.icon(
            onPressed: widget.isSubmitting
                ? null
                : _submit,
            icon: widget.isSubmitting
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child:
                        CircularProgressIndicator(
                      strokeWidth: 2,
                    ),
                  )
                : Icon(
                    widget.isEditing
                        ? Icons.save_outlined
                        : Icons.add_rounded,
                  ),
            label: Text(
              widget.isSubmitting
                  ? widget.isEditing
                      ? 'Updating...'
                      : 'Creating...'
                  : widget.isEditing
                      ? 'Update Product'
                      : 'Create Product',
            ),
          ),
        ),
      ),
    );
  }

  // ===========================================================================
  // TEXT FIELD
  // ===========================================================================

  Widget _buildTextField({
    required TextEditingController
        controller,
    required String label,
    required String hint,
    IconData? prefixIcon,
    TextInputType? keyboardType,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      validator: validator,
      textCapitalization:
          TextCapitalization.sentences,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: maxLines == 1
            ? Icon(prefixIcon)
            : Padding(
                padding:
                    const EdgeInsets.only(
                  bottom: 72,
                ),
                child: Icon(prefixIcon),
              ),
        alignLabelWithHint:
            maxLines > 1,
      ),
    );
  }

  // ===========================================================================
  // VALIDATORS
  // ===========================================================================

  String? _requiredValidator(
    String? value,
  ) {
    if (value == null ||
        value.trim().isEmpty) {
      return 'This field is required';
    }

    return null;
  }

  String? _priceValidator(
    String? value,
  ) {
    if (value == null ||
        value.trim().isEmpty) {
      return 'Price is required';
    }

    final price =
        double.tryParse(value.trim());

    if (price == null) {
      return 'Enter a valid price';
    }

    if (price < 0) {
      return 'Price cannot be negative';
    }

    return null;
  }

  String? _discountValidator(
    String? value,
  ) {
    if (value == null ||
        value.trim().isEmpty) {
      return null;
    }

    final discount =
        double.tryParse(value.trim());

    if (discount == null) {
      return 'Enter a valid discount';
    }

    if (discount < 0 ||
        discount > 100) {
      return 'Must be between 0 and 100';
    }

    return null;
  }

  String? _integerValidator(
    String? value,
  ) {
    if (value == null ||
        value.trim().isEmpty) {
      return 'This field is required';
    }

    final number =
        int.tryParse(value.trim());

    if (number == null) {
      return 'Enter a valid number';
    }

    if (number < 0) {
      return 'Cannot be negative';
    }

    return null;
  }

  String? _optionalNumberValidator(
    String? value,
  ) {
    if (value == null ||
        value.trim().isEmpty) {
      return null;
    }

    final number =
        double.tryParse(value.trim());

    if (number == null) {
      return 'Enter a valid number';
    }

    if (number < 0) {
      return 'Cannot be negative';
    }

    return null;
  }

  String? _urlValidator(
    String? value,
  ) {
    if (value == null ||
        value.trim().isEmpty) {
      return null;
    }

    final uri = Uri.tryParse(
      value.trim(),
    );

    if (uri == null ||
        !uri.hasScheme ||
        !uri.hasAuthority) {
      return 'Enter a valid image URL';
    }

    return null;
  }
}

// =============================================================================
// FORM SECTION
// =============================================================================

class _FormSection extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<Widget> children;

  const _FormSection({
    required this.title,
    required this.icon,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme =
        Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius:
            BorderRadius.circular(18),
        border: Border.all(
          color: colorScheme
              .outlineVariant
              .withValues(alpha: 0.6),
        ),
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: colorScheme.primary
                      .withValues(alpha: 0.1),
                  borderRadius:
                      BorderRadius.circular(10),
                ),
                child: Icon(
                  icon,
                  size: 20,
                  color: colorScheme.primary,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                title,
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(
                      fontWeight:
                          FontWeight.w800,
                    ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          ...children,
        ],
      ),
    );
  }
}

// =============================================================================
// IMAGE PREVIEW
// =============================================================================

class _ImagePreview extends StatelessWidget {
  final String imageUrl;

  const _ImagePreview({
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius:
          BorderRadius.circular(14),
      child: Container(
        height: 180,
        width: double.infinity,
        color: Theme.of(context)
            .colorScheme
            .surfaceContainerHighest,
        child: Image.network(
          imageUrl,
          fit: BoxFit.contain,
          errorBuilder: (
            context,
            error,
            stackTrace,
          ) {
            return const Center(
              child: Text(
                'Unable to preview image',
              ),
            );
          },
          loadingBuilder: (
            context,
            child,
            loadingProgress,
          ) {
            if (loadingProgress == null) {
              return child;
            }

            return const Center(
              child:
                  CircularProgressIndicator(),
            );
          },
        ),
      ),
    );
  }
}
