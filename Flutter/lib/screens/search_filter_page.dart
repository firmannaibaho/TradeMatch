import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:trade_match/theme.dart';

class SearchFilterPage extends StatefulWidget {
  final Map<String, dynamic>? initialFilters;

  const SearchFilterPage({super.key, this.initialFilters});

  @override
  State<SearchFilterPage> createState() => _SearchFilterPageState();
}

class _SearchFilterPageState extends State<SearchFilterPage> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategory = 'Semua';
  RangeValues _priceRange = const RangeValues(0, 10000000);
  double _maxDistance = 50;
  final List<String> _selectedConditions = [];

  final List<Map<String, String>> _categories = const [
    {'label': 'Semua', 'value': 'All'},
    {'label': 'Elektronik', 'value': 'Electronics'},
    {'label': 'Fashion', 'value': 'Fashion'},
    {'label': 'Buku', 'value': 'Books'},
    {'label': 'Olahraga', 'value': 'Sports'},
    {'label': 'Rumah Tangga', 'value': 'Home & Living'},
    {'label': 'Gaming', 'value': 'Gaming'},
    {'label': 'Lainnya', 'value': 'Others'},
  ];

  final List<Map<String, String>> _conditions = const [
    {'label': 'Baru', 'value': 'new'},
    {'label': 'Seperti Baru', 'value': 'like_new'},
    {'label': 'Baik', 'value': 'good'},
    {'label': 'Cukup', 'value': 'fair'},
    {'label': 'Kurang Baik', 'value': 'poor'},
  ];

  @override
  void initState() {
    super.initState();
    final initial = widget.initialFilters;
    if (initial != null) {
      _searchController.text = (initial['search'] as String?) ?? '';
      _selectedCategory = (initial['category'] as String?) ?? 'All';
      final minPrice = (initial['minPrice'] as num?)?.toDouble() ?? 0;
      final maxPrice = (initial['maxPrice'] as num?)?.toDouble() ?? 10000000;
      _priceRange = RangeValues(
        minPrice.clamp(0, 10000000),
        maxPrice.clamp(0, 10000000),
      );
      _maxDistance = ((initial['maxDistance'] as num?)?.toDouble() ?? 50)
          .clamp(0, 100);
      final conds = initial['conditions'];
      if (conds is List) {
        _selectedConditions.addAll(conds.map((e) => e.toString()));
      }
    } else {
      _selectedCategory = 'All';
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cari & Filter'),
        backgroundColor: AppColors.surface,
        elevation: 0,
        actions: [
          TextButton(onPressed: _resetFilters, child: const Text('Reset')),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Cari nama atau deskripsi barang...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.button),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.button),
                  borderSide: BorderSide(color: Colors.grey[300]!),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.button),
                  borderSide: BorderSide(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ),
            ),
          ),

          // Filters
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Categories
                  const Text('Kategori', style: AppTextStyles.heading3),
                  const SizedBox(height: 12),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: _categories.map((category) {
                        final value = category['value']!;
                        final label = category['label']!;
                        final isSelected = _selectedCategory == value;
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: FilterChip(
                            selected: isSelected,
                            label: Text(label),
                            onSelected: (selected) {
                              setState(() {
                                _selectedCategory = value;
                              });
                            },
                            selectedColor: Theme.of(
                              context,
                            ).colorScheme.primary.withOpacity(0.2),
                            checkmarkColor: Theme.of(
                              context,
                            ).colorScheme.primary,
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Price Range
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Rentang Harga', style: AppTextStyles.heading3),
                      Text(
                        'Rp ${NumberFormat.decimalPattern('id_ID').format(_priceRange.start.round())} - Rp ${NumberFormat.decimalPattern('id_ID').format(_priceRange.end.round())}',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  RangeSlider(
                    values: _priceRange,
                    min: 0,
                    max: 10000000,
                    divisions: 100,
                    activeColor: Theme.of(context).colorScheme.primary,
                    inactiveColor: Theme.of(
                      context,
                    ).colorScheme.primary.withOpacity(0.2),
                    onChanged: (values) {
                      setState(() {
                        _priceRange = values;
                      });
                    },
                  ),
                  const SizedBox(height: 24),

                  // Distance
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Jarak Maksimal',
                        style: AppTextStyles.heading3,
                      ),
                      Text(
                        '${_maxDistance.round()} km',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Slider(
                    value: _maxDistance,
                    min: 0,
                    max: 100,
                    divisions: 20,
                    activeColor: Theme.of(context).colorScheme.primary,
                    inactiveColor: Theme.of(
                      context,
                    ).colorScheme.primary.withOpacity(0.2),
                    onChanged: (value) {
                      setState(() {
                        _maxDistance = value;
                      });
                    },
                  ),
                  const SizedBox(height: 24),

                  // Condition
                  const Text('Kondisi Barang', style: AppTextStyles.heading3),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _conditions.map((condition) {
                      final value = condition['value']!;
                      final label = condition['label']!;
                      final isSelected = _selectedConditions.contains(value);
                      return FilterChip(
                        selected: isSelected,
                        label: Text(label),
                        onSelected: (selected) {
                          setState(() {
                            if (selected) {
                              _selectedConditions.add(value);
                            } else {
                              _selectedConditions.remove(value);
                            }
                          });
                        },
                        selectedColor: Theme.of(
                          context,
                        ).colorScheme.primary.withOpacity(0.2),
                        checkmarkColor: Theme.of(context).colorScheme.primary,
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),

          // Apply Button
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                ),
              ],
            ),
            child: SizedBox(
              width: double.infinity,
              child: GradientButton(
                text: 'Terapkan Filter',
                onPressed: _applyFilters,
                icon: Icons.check,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _resetFilters() {
    setState(() {
      _searchController.clear();
      _selectedCategory = 'All';
      _priceRange = const RangeValues(0, 10000000);
      _maxDistance = 50;
      _selectedConditions.clear();
    });
  }

  void _applyFilters() {
    Navigator.pop(context, {
      'search': _searchController.text.trim(),
      'category': _selectedCategory,
      'minPrice': _priceRange.start,
      'maxPrice': _priceRange.end,
      'maxDistance': _maxDistance,
      'conditions': List<String>.from(_selectedConditions),
    });
  }
}
