
import 'package:api_integrations/provider/product_provider.dart';
import 'package:api_integrations/veiw/products/widget/product_form.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';



class AddProductScreen extends StatelessWidget {
  const AddProductScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Product'),
      ),
      body: Consumer<ProductProvider>(
        builder: (
          context,
          provider,
          child,
        ) {
          return ProductForm(
            categories: provider.categories,
            isLoadingCategories:
                provider.isLoadingCategories,
            isSubmitting:
                provider.isSubmitting,
            onSubmit: (product) async {
              final success =
                  await provider.createProduct(
                product,
              );

              if (!context.mounted) return;

              if (success) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Product created successfully',
                    ),
                  ),
                );

                Navigator.pop(context, true);
              } else {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(
                  SnackBar(
                    content: Text(
                      provider.errorMessage ??
                          'Failed to create product.',
                    ),
                  ),
                );
              }
            },
          );
        },
      ),
    );
  }
}
