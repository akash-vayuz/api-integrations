import 'package:api_integrations/modal/product.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const ProductCard({
    super.key,
    required this.product,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      color: colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: colorScheme.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildImage(context),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildCategory(context),

                    const SizedBox(height: 5),

                    _buildTitle(context),

                    const Spacer(),

                    _buildRatingAndStock(context),

                    const SizedBox(height: 8),

                    _buildPriceRow(context),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // IMAGE
  // ---------------------------------------------------------------------------

  Widget _buildImage(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Stack(
      children: [
        AspectRatio(
          aspectRatio: 1.15,
          child: Container(
            width: double.infinity,
            color: colorScheme.surfaceContainerHighest,
            child: CachedNetworkImage(
              imageUrl: product.thumbnail,
              fit: BoxFit.cover,

              placeholder: (context, url) {
                return const Center(
                  child: SizedBox(
                    width: 26,
                    height: 26,
                    child: CircularProgressIndicator(strokeWidth: 2.5),
                  ),
                );
              },

              errorWidget: (context, url, error) {
                return Center(
                  child: Icon(
                    Icons.image_not_supported_outlined,
                    size: 42,
                    color: colorScheme.onSurfaceVariant,
                  ),
                );
              },
            ),
          ),
        ),

        // Discount badge
        if (product.discountPercentage > 0)
          Positioned(
            top: 10,
            left: 10,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
              decoration: BoxDecoration(
                color: colorScheme.error,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '${product.discountPercentage.toStringAsFixed(0)}% OFF',
                style: TextStyle(
                  color: colorScheme.onError,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),

        // More menu
        Positioned(
          top: -2,
          right: -4,
          child: Material(
            // color: Colors.black.withValues(alpha: 0.45),
            color: Colors.transparent,
            
            shape: const CircleBorder(),
            child: PopupMenuButton<String>(
              tooltip: 'More options',
              icon: const Icon(
                Icons.more_vert_rounded,
                color: Colors.white,
                size: 20,
              ),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 42, minHeight: 42),
              onSelected: (value) {
                if (value == 'delete') {
                  onDelete();
                }
              },
              itemBuilder: (context) {
                return const [
                  PopupMenuItem(
                    value: 'delete',
                    child: Row(
                      children: [
                        Icon(Icons.delete_outline_rounded, color: Colors.red),
                        SizedBox(width: 10),
                        Text('Delete'),
                      ],
                    ),
                  ),
                ];
              },
            ),
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // CATEGORY
  // ---------------------------------------------------------------------------

  Widget _buildCategory(BuildContext context) {
    final theme = Theme.of(context);

    return Text(
      _formatCategory(product.category),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: theme.textTheme.labelMedium?.copyWith(
        color: theme.colorScheme.primary,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // TITLE
  // ---------------------------------------------------------------------------

  Widget _buildTitle(BuildContext context) {
    final theme = Theme.of(context);

    return Text(
      product.title,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: theme.textTheme.titleSmall?.copyWith(
        fontWeight: FontWeight.w700,
        height: 1.25,
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // RATING + STOCK
  // ---------------------------------------------------------------------------

  Widget _buildRatingAndStock(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        const Icon(Icons.star_rounded, size: 17, color: Colors.amber),

        const SizedBox(width: 4),

        Text(
          product.rating.toStringAsFixed(1),
          style: theme.textTheme.labelMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),

        const SizedBox(width: 8),

        Container(
          width: 4,
          height: 4,
          decoration: BoxDecoration(
            color: theme.colorScheme.onSurfaceVariant,
            shape: BoxShape.circle,
          ),
        ),

        const SizedBox(width: 8),

        Expanded(
          child: Text(
            _stockText(),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.labelMedium?.copyWith(
              color: _stockColor(context),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // PRICE
  // ---------------------------------------------------------------------------

  Widget _buildPriceRow(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          '\$${product.price.toStringAsFixed(2)}',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w800,
            color: theme.colorScheme.primary,
          ),
        ),

        const Spacer(),

        if (product.discountPercentage > 0)
          Text(
            '\$${_originalPrice().toStringAsFixed(2)}',
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              decoration: TextDecoration.lineThrough,
            ),
          ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // STOCK
  // ---------------------------------------------------------------------------

  String _stockText() {
    if (product.stock <= 0) {
      return 'Out of stock';
    }

    if (product.stock <= 10) {
      return '${product.stock} left';
    }

    return 'In stock';
  }

  Color _stockColor(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    if (product.stock <= 0) {
      return colorScheme.error;
    }

    if (product.stock <= 10) {
      return Colors.orange.shade700;
    }

    return Colors.green.shade600;
  }

  // ---------------------------------------------------------------------------
  // ORIGINAL PRICE
  // ---------------------------------------------------------------------------

  double _originalPrice() {
    if (product.discountPercentage <= 0) {
      return product.price;
    }

    return product.price / (1 - product.discountPercentage / 100);
  }

  // ---------------------------------------------------------------------------
  // CATEGORY FORMAT
  // ---------------------------------------------------------------------------

  String _formatCategory(String category) {
    return category
        .split('-')
        .map(
          (word) => word.isEmpty
              ? word
              : '${word[0].toUpperCase()}${word.substring(1)}',
        )
        .join(' ');
  }
}
