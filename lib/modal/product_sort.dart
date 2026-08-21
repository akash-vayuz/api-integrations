
enum ProductSortField {
  title,
  price,
  rating,
  stock,
  discountPercentage,
}

enum SortOrder {
  ascending,
  descending,
}

extension ProductSortFieldExtension
    on ProductSortField {
  String get value {
    switch (this) {
      case ProductSortField.title:
        return 'title';

      case ProductSortField.price:
        return 'price';

      case ProductSortField.rating:
        return 'rating';

      case ProductSortField.stock:
        return 'stock';

      case ProductSortField.discountPercentage:
        return 'discountPercentage';
    }
  }
}

extension SortOrderExtension on SortOrder {
  String get value {
    switch (this) {
      case SortOrder.ascending:
        return 'asc';

      case SortOrder.descending:
        return 'desc';
    }
  }
}
