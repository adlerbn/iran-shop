import 'package:tabler_icons_next/tabler_icons_next.dart' as tabler;
import 'package:iran_shop_hub/core/design_system/widgets/app_icon.dart';
import 'package:iran_shop_hub/l10n/app_language.dart';
import 'package:iran_shop_hub/core/design_system/app_tokens.dart';
import 'package:iran_shop_hub/core/utils/persian_text_normalizer.dart';
import 'package:iran_shop_hub/features/products/domain/entities/category_item.dart';
import 'package:iran_shop_hub/features/products/domain/entities/product_filter.dart';
import 'package:material_ui/material_ui.dart';

class ProductFilterSheet extends StatefulWidget {
  const ProductFilterSheet({
    required this.initialFilter,
    required this.categories,
    required this.minBoundPrice,
    required this.maxBoundPrice,
    super.key,
  });

  final ProductFilter initialFilter;
  final List<CategoryItem> categories;
  final int minBoundPrice;
  final int maxBoundPrice;

  @override
  State<ProductFilterSheet> createState() => _ProductFilterSheetState();
}

class _ProductFilterSheetState extends State<ProductFilterSheet> {
  late Set<String> _selectedCategories;
  late ProductSortBy _sortBy;
  late RangeValues _priceRange;
  late bool _priceFilterEnabled;

  @override
  void initState() {
    super.initState();
    _selectedCategories = Set<String>.from(widget.initialFilter.categoryIds);
    _sortBy = widget.initialFilter.sortBy;
    final minBound = widget.minBoundPrice.toDouble();
    final maxBound = widget.maxBoundPrice > widget.minBoundPrice
        ? widget.maxBoundPrice.toDouble()
        : minBound + 1000000;
    _priceFilterEnabled = widget.initialFilter.minPrice != null ||
        widget.initialFilter.maxPrice != null;
    _priceRange = RangeValues(
      (widget.initialFilter.minPrice?.toDouble() ?? minBound)
          .clamp(minBound, maxBound),
      (widget.initialFilter.maxPrice?.toDouble() ?? maxBound)
          .clamp(minBound, maxBound),
    );
  }

  @override
  Widget build(BuildContext context) {
    final minBound = widget.minBoundPrice.toDouble();
    final maxBound = widget.maxBoundPrice > widget.minBoundPrice
        ? widget.maxBoundPrice.toDouble()
        : minBound + 1000000;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.md,
          AppSpacing.sm,
          AppSpacing.md,
          AppSpacing.md,
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: AppSpacing.sm),
                  decoration: BoxDecoration(
                    color: context.colors.outlineVariant,
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                  ),
                ),
              ),
              Row(
                children: [
                  Text(
                    context.strings.filterAndSort,
                    style: context.textStyles.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: () {
                      setState(() {
                        _selectedCategories.clear();
                        _sortBy = ProductSortBy.newest;
                        _priceFilterEnabled = false;
                        _priceRange = RangeValues(minBound, maxBound);
                      });
                    },
                    child: Text(context.strings.clearAll),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                context.strings.sortBy,
                style: context.textStyles.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Wrap(
                spacing: AppSpacing.xs,
                runSpacing: AppSpacing.xs,
                children: [
                  _buildSortChip(ProductSortBy.newest, context.strings.newestFirst),
                  _buildSortChip(ProductSortBy.oldest, context.strings.oldestFirst),
                  _buildSortChip(ProductSortBy.priceAsc, context.strings.lowestPrice),
                  _buildSortChip(ProductSortBy.priceDesc, context.strings.highestPrice),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                context.strings.categoriesSelectMultiple,
                style: context.textStyles.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Wrap(
                spacing: AppSpacing.xs,
                runSpacing: AppSpacing.xs,
                children: widget.categories.map((cat) {
                  final selected = _selectedCategories.contains(cat.id);
                  return FilterChip(
                    label: Text(cat.title),
                    selected: selected,
                    onSelected: (value) {
                      setState(() {
                        if (value) {
                          _selectedCategories.add(cat.id);
                        } else {
                          _selectedCategories.remove(cat.id);
                        }
                      });
                    },
                  );
                }).toList(growable: false),
              ),
              const SizedBox(height: AppSpacing.lg),
              Row(
                children: [
                  Text(
                    context.strings.priceRange,
                    style: context.textStyles.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  Switch(
                    value: _priceFilterEnabled,
                    onChanged: (val) => setState(() => _priceFilterEnabled = val),
                  ),
                ],
              ),
              RangeSlider(
                values: _priceRange,
                min: minBound,
                max: maxBound,
                divisions: 40,
                onChanged: (values) {
                  setState(() {
                    _priceFilterEnabled = true;
                    _priceRange = values;
                  });
                },
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    context.strings.from(formatPriceToman(_priceRange.start.round())),
                    style: context.textStyles.bodySmall,
                  ),
                  Text(
                    context.strings.to(formatPriceToman(_priceRange.end.round())),
                    style: context.textStyles.bodySmall,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              FilledButton.icon(
                onPressed: () {
                  final next = widget.initialFilter.copyWith(
                    categoryIds: Set<String>.from(_selectedCategories),
                    sortBy: _sortBy,
                    minPrice: () =>
                        _priceFilterEnabled ? _priceRange.start.round() : null,
                    maxPrice: () =>
                        _priceFilterEnabled ? _priceRange.end.round() : null,
                  );
                  Navigator.of(context).pop(next);
                },
                icon: const AppIcon(tabler.Check.new),
                label: Text(context.strings.applyFilters),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSortChip(ProductSortBy value, String label) {
    return ChoiceChip(
      label: Text(label),
      selected: _sortBy == value,
      onSelected: (_) => setState(() => _sortBy = value),
    );
  }
}
