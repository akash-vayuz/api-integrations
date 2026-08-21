

import 'package:api_integrations/modal/product.dart';
import 'package:api_integrations/modal/product_category.dart';
import 'package:api_integrations/modal/product_response.dart';
import 'package:api_integrations/modal/product_sort.dart';
import 'package:api_integrations/services/product_services.dart';
import 'package:flutter/foundation.dart';

import '../core/network/api_exception.dart';


enum ProductStatus {
  initial,
  loading,
  success,
  empty,
  error,
}

class ProductProvider extends ChangeNotifier {
  final ProductService _service;

  ProductProvider(this._service);

  // ---------------------------------------------------------------------------
  // STATE
  // ---------------------------------------------------------------------------

  List<Product> _products = [];

  List<ProductCategory> _categories = [];

  ProductStatus _status = ProductStatus.initial;

  String? _errorMessage;

  String _searchQuery = '';

  String? _selectedCategory;

  ProductSortField? _sortBy;

  SortOrder? _sortOrder;

  int _total = 0;

  int _skip = 0;

  final int _limit = 20;

  bool _isLoadingMore = false;

  bool _isSubmitting = false;

  bool _isDeleting = false;

  bool _isLoadingCategories = false;

  // ---------------------------------------------------------------------------
  // GETTERS
  // ---------------------------------------------------------------------------

  List<Product> get products =>
      List.unmodifiable(_products);

  List<ProductCategory> get categories =>
      List.unmodifiable(_categories);

  ProductStatus get status => _status;

  String? get errorMessage => _errorMessage;

  String get searchQuery => _searchQuery;

  String? get selectedCategory => _selectedCategory;

  ProductSortField? get sortBy => _sortBy;

  SortOrder? get sortOrder => _sortOrder;

  int get total => _total;

  int get limit => _limit;

  bool get isLoadingMore => _isLoadingMore;

  bool get isSubmitting => _isSubmitting;

  bool get isDeleting => _isDeleting;

  bool get isLoadingCategories =>
      _isLoadingCategories;

  bool get hasMore =>
      _products.length < _total;

  // ---------------------------------------------------------------------------
  // FETCH PRODUCTS
  // ---------------------------------------------------------------------------

  Future<void> fetchProducts({
    bool refresh = false,
  }) async {
    if (_status == ProductStatus.loading &&
        !refresh) {
      return;
    }

    if (refresh) {
      _skip = 0;
      _products = [];
    }

    _status = ProductStatus.loading;
    _errorMessage = null;

    notifyListeners();

    try {
      final response = await _fetchProducts();

      _setProducts(response);

      _status = _products.isEmpty
          ? ProductStatus.empty
          : ProductStatus.success;
    } on ApiException catch (e) {
      _status = ProductStatus.error;
      _errorMessage = e.message;
    } catch (_) {
      _status = ProductStatus.error;
      _errorMessage = 'Unable to load products.';
    }

    notifyListeners();
  }

  // ---------------------------------------------------------------------------
  // LOAD MORE / PAGINATION
  // ---------------------------------------------------------------------------

  Future<void> loadMoreProducts() async {
    if (_isLoadingMore || !hasMore) {
      return;
    }

    _isLoadingMore = true;
    _errorMessage = null;

    notifyListeners();

    try {
      final response = await _fetchProducts(
        skip: _products.length,
      );

      _products.addAll(response.products);

      _total = response.total;

      _skip = _products.length;
    } on ApiException catch (e) {
      _errorMessage = e.message;
    } catch (_) {
      _errorMessage =
          'Unable to load more products.';
    }

    _isLoadingMore = false;

    notifyListeners();
  }

  // ---------------------------------------------------------------------------
  // INTERNAL FETCH
  // ---------------------------------------------------------------------------

  Future<ProductResponse> _fetchProducts({
    int? skip,
  }) {
    final currentSkip =
        skip ?? _skip;

    // Search
    if (_searchQuery.trim().isNotEmpty) {
      return _service.searchProducts(
        query: _searchQuery.trim(),
        limit: _limit,
        skip: currentSkip,
        sortBy: _sortBy?.value,
        order: _sortOrder?.value,
      );
    }

    // Category
    if (_selectedCategory != null &&
        _selectedCategory!.isNotEmpty) {
      return _service.getProductsByCategory(
        category: _selectedCategory!,
        limit: _limit,
        skip: currentSkip,
        sortBy: _sortBy?.value,
        order: _sortOrder?.value,
      );
    }

    // Normal products
    return _service.getProducts(
      limit: _limit,
      skip: currentSkip,
      sortBy: _sortBy?.value,
      order: _sortOrder?.value,
    );
  }

  // ---------------------------------------------------------------------------
  // SET PRODUCTS
  // ---------------------------------------------------------------------------

  void _setProducts(
    ProductResponse response,
  ) {
    _products = response.products;

    _total = response.total;

    _skip = response.skip + response.products.length;
  }

  // ---------------------------------------------------------------------------
  // SEARCH
  // ---------------------------------------------------------------------------

  Future<void> searchProducts(
    String query,
  ) async {
    _searchQuery = query.trim();

    _skip = 0;
    _products = [];

    await fetchProducts(
      refresh: true,
    );
  }

  // ---------------------------------------------------------------------------
  // CLEAR SEARCH
  // ---------------------------------------------------------------------------

  Future<void> clearSearch() async {
    if (_searchQuery.isEmpty) {
      return;
    }

    _searchQuery = '';

    await fetchProducts(
      refresh: true,
    );
  }

  // ---------------------------------------------------------------------------
  // CATEGORY
  // ---------------------------------------------------------------------------

  Future<void> selectCategory(
    String? category,
  ) async {
    _selectedCategory = category;

    _skip = 0;
    _products = [];

    await fetchProducts(
      refresh: true,
    );
  }

  // ---------------------------------------------------------------------------
  // SORT
  // ---------------------------------------------------------------------------

  Future<void> setSorting({
    ProductSortField? sortBy,
    SortOrder? order,
  }) async {
    _sortBy = sortBy;
    _sortOrder = order;

    _skip = 0;
    _products = [];

    await fetchProducts(
      refresh: true,
    );
  }

  // ---------------------------------------------------------------------------
  // CLEAR FILTERS
  // ---------------------------------------------------------------------------

  Future<void> clearFilters() async {
    _searchQuery = '';
    _selectedCategory = null;
    _sortBy = null;
    _sortOrder = null;

    _skip = 0;
    _products = [];

    await fetchProducts(
      refresh: true,
    );
  }

  // ---------------------------------------------------------------------------
  // FETCH CATEGORIES
  // ---------------------------------------------------------------------------

  Future<void> fetchCategories() async {
    if (_isLoadingCategories) {
      return;
    }

    _isLoadingCategories = true;

    notifyListeners();

    try {
      _categories =
          await _service.getCategories();
    } on ApiException catch (e) {
      _errorMessage = e.message;
    } catch (_) {
      _errorMessage =
          'Unable to load categories.';
    }

    _isLoadingCategories = false;

    notifyListeners();
  }

  // ---------------------------------------------------------------------------
  // GET SINGLE PRODUCT
  // ---------------------------------------------------------------------------

  Future<Product?> getProduct(
    int id,
  ) async {
    try {
      return await _service.getProduct(id);
    } on ApiException catch (e) {
      _errorMessage = e.message;
    } catch (_) {
      _errorMessage =
          'Unable to load product.';
    }

    notifyListeners();

    return null;
  }

  // ---------------------------------------------------------------------------
  // CREATE PRODUCT
  // ---------------------------------------------------------------------------

  Future<bool> createProduct(
    Product product,
  ) async {
    _isSubmitting = true;
    _errorMessage = null;

    notifyListeners();

    try {
      final createdProduct =
          await _service.createProduct(
        product,
      );

      // DummyJSON simulates POST, so update
      // our local state manually.
 
      _products.insert(
        0,
        createdProduct,
      );
  

      _total++;

      _isSubmitting = false;

      notifyListeners();

      return true;
    } on ApiException catch (e) {
      _isSubmitting = false;
      _errorMessage = e.message;

      notifyListeners();

      return false;
    } catch (e) {
      _isSubmitting = false;
      _errorMessage =
          'Failed to create product.';

      debugPrint("print faileds fails $e");

      notifyListeners();

      return false;
    }
  }

  // ---------------------------------------------------------------------------
  // UPDATE PRODUCT - PUT
  // ---------------------------------------------------------------------------

  Future<bool> updateProduct(
    Product product,
  ) async {
    _isSubmitting = true;
    _errorMessage = null;

    notifyListeners();

    try {
      final updatedProduct =
          await _service.updateProduct(
        product,
      );

      final index = _products.indexWhere(
        (item) => item.id == product.id,
      );

      if (index != -1) {
        _products[index] = updatedProduct;
      }

      _isSubmitting = false;

      notifyListeners();

      return true;
    } on ApiException catch (e) {
      _isSubmitting = false;
      _errorMessage = e.message;

      notifyListeners();

      return false;
    } catch (e) {
      _isSubmitting = false;
      _errorMessage =
          'Failed to update product.';

      print("erorrrrrrrrrrrrrrrrrrro $e");

      notifyListeners();

      return false;
    }
  }

  // ---------------------------------------------------------------------------
  // PATCH PRODUCT
  // ---------------------------------------------------------------------------

  Future<bool> patchProduct({
    required int id,
    required Map<String, dynamic> data,
  }) async {
    _isSubmitting = true;
    _errorMessage = null;

    notifyListeners();

    try {
      final updatedProduct =
          await _service.patchProduct(
        id: id,
        data: data,
      );

      final index = _products.indexWhere(
        (item) => item.id == id,
      );

      if (index != -1) {
        _products[index] = updatedProduct;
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
          'Failed to update product.';

      notifyListeners();

      return false;
    }
  }

  // ---------------------------------------------------------------------------
  // DELETE PRODUCT
  // ---------------------------------------------------------------------------

  Future<bool> deleteProduct(
    int id,
  ) async {
    _isDeleting = true;
    _errorMessage = null;

    notifyListeners();

    try {
      await _service.deleteProduct(id);

      // DummyJSON DELETE is simulated,
      // therefore remove it locally.
      _products.removeWhere(
        (product) => product.id == id,
      );

      if (_total > 0) {
        _total--;
      }

      _isDeleting = false;

      _status = _products.isEmpty
          ? ProductStatus.empty
          : ProductStatus.success;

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
          'Failed to delete product.';

      notifyListeners();

      return false;
    }
  }

  // ---------------------------------------------------------------------------
  // RESET ERROR
  // ---------------------------------------------------------------------------

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
