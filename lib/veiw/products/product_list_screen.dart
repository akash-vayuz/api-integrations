import 'dart:async';

import 'package:api_integrations/components/delete_confirmation_dialog.dart';
import 'package:api_integrations/modal/product_sort.dart';
import 'package:api_integrations/provider/product_provider.dart';
import 'package:api_integrations/veiw/products/add_product_screen.dart';
import 'package:api_integrations/veiw/products/product_detail_screen.dart';
import 'package:api_integrations/veiw/products/widget/product_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  final TextEditingController _searchController = TextEditingController();

  final ScrollController _scrollController = ScrollController();

  Timer? _searchDebounce;

  @override
  void initState() {
    super.initState();

    _searchController.addListener(_onSearchChanged);

    _scrollController.addListener(_onScroll);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = context.read<ProductProvider>();

      provider.fetchProducts();
      provider.fetchCategories();
    });
  }

  @override
  void dispose() {
    _searchDebounce?.cancel();

    _searchController.removeListener(_onSearchChanged);

    _searchController.dispose();
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();

    super.dispose();
  }

  // ---------------------------------------------------------------------------
  // SEARCH
  // ---------------------------------------------------------------------------

  void _onSearchChanged() {
    _searchDebounce?.cancel();

    _searchDebounce = Timer(const Duration(milliseconds: 500), () {
      if (!mounted) return;

      context.read<ProductProvider>().searchProducts(_searchController.text);
    });
  }

  // ---------------------------------------------------------------------------
  // PAGINATION
  // ---------------------------------------------------------------------------

  void _onScroll() {
    if (!_scrollController.hasClients) {
      return;
    }

    final position = _scrollController.position;

    if (position.pixels >= position.maxScrollExtent - 400) {
      context.read<ProductProvider>().loadMoreProducts();
    }
  }

  // ---------------------------------------------------------------------------
  // REFRESH
  // ---------------------------------------------------------------------------

  Future<void> _refresh() async {
    await context.read<ProductProvider>().fetchProducts(refresh: true);
  }

  // ---------------------------------------------------------------------------
  // CATEGORY
  // ---------------------------------------------------------------------------

  Future<void> _showCategoryFilter() async {
    final provider = context.read<ProductProvider>();

    final selected = await showModalBottomSheet<String?>(
      context: context,
      showDragHandle: true,
      builder: (context) {
        return _CategoryBottomSheet(
          categories: provider.categories,
          selectedCategory: provider.selectedCategory,
        );
      },
    );

    if (!mounted) return;

    if (selected == '__clear__') {
      await provider.selectCategory(null);
      return;
    }

    if (selected != null) {
      await provider.selectCategory(selected);
    }
  }

  // ---------------------------------------------------------------------------
  // SORT
  // ---------------------------------------------------------------------------

  Future<void> _showSortOptions() async {
    final provider = context.read<ProductProvider>();

    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (context) {
        return _SortBottomSheet(
          selectedSort: provider.sortBy,
          selectedOrder: provider.sortOrder,
          onApply: (ProductSortField? sort, SortOrder? order) async {
            Navigator.pop(context);

            await provider.setSorting(sortBy: sort, order: order);
          },
        );
      },
    );
  }

  // ---------------------------------------------------------------------------
  // DELETE
  // ---------------------------------------------------------------------------

  Future<void> _deleteProduct(int productId, String productName) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (_) => DeleteConfirmationDialog(
        title: 'Delete Product?',
        message: 'Are you sure you want to delete "$productName"?',
      ),
    );

    if (shouldDelete != true || !mounted) {
      return;
    }

    final provider = context.read<ProductProvider>();

    final success = await provider.deleteProduct(productId);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          success
              ? 'Product deleted successfully'
              : provider.errorMessage ?? 'Failed to delete product',
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // ADD PRODUCT
  // ---------------------------------------------------------------------------

  Future<void> _addProduct() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AddProductScreen()),
    );
  }

  // ---------------------------------------------------------------------------
  // PRODUCT DETAILS
  // ---------------------------------------------------------------------------

  void _openDetails(int productId) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProductDetailScreen(productId: productId),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // BUILD
  // ---------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
        actions: [
          IconButton(
            tooltip: 'Sort',
            onPressed: _showSortOptions,
            icon: const Icon(Icons.sort_rounded),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addProduct,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add Product'),
      ),
      body: Consumer<ProductProvider>(
        builder: (context, provider, child) {
          return Column(
            children: [
              _buildSearchAndFilters(provider),
              _buildActiveFilters(provider),
              Expanded(child: _buildContent(provider)),
            ],
          );
        },
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // SEARCH + FILTERS
  // ---------------------------------------------------------------------------

  Widget _buildSearchAndFilters(ProductProvider provider) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _searchController,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: 'Search products...',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        onPressed: () {
                          _searchController.clear();
                        },
                        icon: const Icon(Icons.clear_rounded),
                      )
                    : null,
              ),
            ),
          ),
          const SizedBox(width: 10),
          _FilterButton(
            icon: Icons.tune_rounded,
            onPressed: _showCategoryFilter,
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // ACTIVE FILTERS
  // ---------------------------------------------------------------------------

  Widget _buildActiveFilters(ProductProvider provider) {
    final hasCategory = provider.selectedCategory != null;

    final hasSort = provider.sortBy != null;

    if (!hasCategory && !hasSort) {
      return const SizedBox.shrink();
    }

    return SizedBox(
      height: 52,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        children: [
          if (hasCategory)
            InputChip(
              label: Text(provider.selectedCategory!),
              onDeleted: () {
                provider.selectCategory(null);
              },
            ),

          if (hasCategory) const SizedBox(width: 8),

          if (hasSort)
            InputChip(
              avatar: const Icon(Icons.sort_rounded, size: 18),
              label: Text(_sortLabel(provider.sortBy!, provider.sortOrder)),
              onDeleted: () {
                provider.setSorting();
              },
            ),

          const SizedBox(width: 8),

          ActionChip(
            label: const Text('Clear filters'),
            onPressed: () {
              _searchController.clear();

              provider.clearFilters();
            },
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // CONTENT
  // ---------------------------------------------------------------------------

  Widget _buildContent(ProductProvider provider) {
    if (provider.status == ProductStatus.loading) {
      return _buildLoading();
    }

    if (provider.status == ProductStatus.error) {
      return _buildError(provider);
    }

    if (provider.status == ProductStatus.empty) {
      return _buildEmpty(provider);
    }

    if (provider.products.isEmpty) {
      return _buildEmpty(provider);
    }

    return RefreshIndicator(
      onRefresh: _refresh,
      child: CustomScrollView(
        controller: _scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 120),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate((context, index) {
                if (index >= provider.products.length) {
                  return const SizedBox.shrink();
                }

                final product = provider.products[index];

                return ProductCard(
                  product: product,
                  onTap: () {
                    _openDetails(product.id!);
                  },
                  onDelete: () {
                    _deleteProduct(product.id!, product.title);
                  },
                );
              }, childCount: provider.products.length),
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 320,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 0.58,
              ),
            ),
          ),

          if (provider.isLoadingMore)
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Center(child: CircularProgressIndicator()),
              ),
            ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // LOADING
  // ---------------------------------------------------------------------------

  Widget _buildLoading() {
    return const Center(child: CircularProgressIndicator());
  }

  // ---------------------------------------------------------------------------
  // ERROR
  // ---------------------------------------------------------------------------

  Widget _buildError(ProductProvider provider) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.cloud_off_rounded,
              size: 64,
              color: Theme.of(context).colorScheme.error,
            ),
            const SizedBox(height: 16),
            Text(
              'Something went wrong',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Text(
              provider.errorMessage ?? 'Unable to load products.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: () {
                provider.fetchProducts(refresh: true);
              },
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Try Again'),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // EMPTY
  // ---------------------------------------------------------------------------

  Widget _buildEmpty(ProductProvider provider) {
    final hasFilters =
        provider.searchQuery.isNotEmpty || provider.selectedCategory != null;

    return RefreshIndicator(
      onRefresh: _refresh,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.55,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      hasFilters
                          ? Icons.search_off_rounded
                          : Icons.inventory_2_outlined,
                      size: 72,
                      color: Colors.grey.shade400,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      hasFilters
                          ? 'No products found'
                          : 'No products available',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      hasFilters
                          ? 'Try changing your search or filters.'
                          : 'There are no products to display.',
                      textAlign: TextAlign.center,
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium?.copyWith(color: Colors.grey),
                    ),
                    if (hasFilters) ...[
                      const SizedBox(height: 20),
                      OutlinedButton(
                        onPressed: () {
                          _searchController.clear();

                          provider.clearFilters();
                        },
                        child: const Text('Clear Filters'),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // SORT LABEL
  // ---------------------------------------------------------------------------

  String _sortLabel(ProductSortField field, SortOrder? order) {
    final name = switch (field) {
      ProductSortField.title => 'Name',
      ProductSortField.price => 'Price',
      ProductSortField.rating => 'Rating',
      ProductSortField.stock => 'Stock',
      ProductSortField.discountPercentage => 'Discount',
    };

    if (order == SortOrder.ascending) {
      return '$name ↑';
    }

    return '$name ↓';
  }
}

// =============================================================================
// FILTER BUTTON
// =============================================================================

class _FilterButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const _FilterButton({required this.icon, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(14),
        child: const SizedBox(
          width: 52,
          height: 52,
          child: Icon(Icons.tune_rounded),
        ),
      ),
    );
  }
}

// =============================================================================
// CATEGORY BOTTOM SHEET
// =============================================================================

class _CategoryBottomSheet extends StatelessWidget {
  final List categories;
  final String? selectedCategory;

  const _CategoryBottomSheet({
    required this.categories,
    required this.selectedCategory,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ClipRRect(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 8, 20, 12),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Filter by Category',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                ),
              ),
            ),

            ListTile(
              leading: const Icon(Icons.apps_rounded),
              title: const Text('All Categories'),
              trailing: selectedCategory == null
                  ? const Icon(Icons.check_rounded)
                  : null,
              onTap: () {
                Navigator.pop(context, '__clear__');
              },
            ),

            Expanded(
              child: ListView.builder(
                // shrinkWrap: true,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final category = categories[index];

                  final isSelected = selectedCategory == category.slug;

                  return ListTile(
                    leading: const Icon(Icons.category_outlined),
                    title: Text(category.name),
                    trailing: isSelected
                        ? const Icon(Icons.check_rounded)
                        : null,
                    onTap: () {
                      Navigator.pop(context, category.slug);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// SORT BOTTOM SHEET
// =============================================================================

class _SortBottomSheet extends StatefulWidget {
  final ProductSortField? selectedSort;
  final SortOrder? selectedOrder;

  final Future<void> Function(ProductSortField?, SortOrder?) onApply;

  const _SortBottomSheet({
    required this.selectedSort,
    required this.selectedOrder,
    required this.onApply,
  });

  @override
  State<_SortBottomSheet> createState() => _SortBottomSheetState();
}

class _SortBottomSheetState extends State<_SortBottomSheet> {
  ProductSortField? _sort;
  SortOrder? _order;

  @override
  void initState() {
    super.initState();

    _sort = widget.selectedSort;
    _order = widget.selectedOrder;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Sort Products',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
            ),

            const SizedBox(height: 16),

            RadioGroup(
              onChanged: (selected) {
                setState(() {
                  _sort = selected;
                });
              },
              groupValue: _sort,
              child: Column(
                children: [
                  _buildSortOption(ProductSortField.title, 'Name'),

                  _buildSortOption(ProductSortField.price, 'Price'),

                  _buildSortOption(ProductSortField.rating, 'Rating'),

                  _buildSortOption(ProductSortField.stock, 'Stock'),

                  _buildSortOption(
                    ProductSortField.discountPercentage,
                    'Discount',
                  ),
                ],
              ),
            ),

            const Divider(),

            RadioGroup<SortOrder>(
              groupValue: _order,
              onChanged: (value) {
                setState(() {
                  _order = value;
                });
              },
              child: Column(
                children: [
                  RadioListTile<SortOrder>(
                    value: SortOrder.ascending,

                    title: const Text('Ascending'),
                    secondary: const Icon(Icons.arrow_upward_rounded),
                  ),

                  RadioListTile<SortOrder>(
                    value: SortOrder.descending,

                    title: const Text('Descending'),
                    secondary: const Icon(Icons.arrow_downward_rounded),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _sort == null || _order == null
                    ? null
                    : () {
                        widget.onApply(_sort, _order);
                      },
                child: const Text('Apply Sorting'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSortOption(ProductSortField value, String title) {
    return RadioListTile<ProductSortField>(value: value, title: Text(title));
  }
}
