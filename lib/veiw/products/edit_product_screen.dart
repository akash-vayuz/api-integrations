import 'package:api_integrations/modal/product.dart';
import 'package:api_integrations/provider/product_provider.dart';
import 'package:api_integrations/veiw/products/widget/product_form.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class EditProductScreen extends StatelessWidget {
  final Product product;

  const EditProductScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Product')),
      body: Consumer<ProductProvider>(
        builder: (context, provider, child) {
          return ProductForm(
            product: product,
            categories: provider.categories,
            isLoadingCategories: provider.isLoadingCategories,
            isSubmitting: provider.isSubmitting,
            onSubmit: (updatedProduct) async {
              final success = await provider.updateProduct(updatedProduct);

              if (!context.mounted) return;

              if (success) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Product updated successfully')),
                );

                Navigator.pop(context, true);
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      provider.errorMessage ?? 'Failed to update product.',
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
