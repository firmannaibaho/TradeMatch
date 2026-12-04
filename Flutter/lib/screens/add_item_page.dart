import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:trade_match/models/category.dart';
import 'package:trade_match/models/item.dart';
import 'package:trade_match/services/supabase_service.dart';
import 'package:trade_match/services/permission_service.dart'; // Technical Implementation: Permissions
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:cached_network_image/cached_network_image.dart'; // Phase 3: Performance
import 'package:trade_match/theme.dart';
import 'package:trade_match/utils/form_validators.dart'; // Form validation utility

class AddItemPage extends StatefulWidget {
  final Item? item; // If provided, we are in Edit mode
  const AddItemPage({super.key, this.item});

  @override
  _AddItemPageState createState() => _AddItemPageState();
}

class _AddItemPageState extends State<AddItemPage> {
  final _formKey = GlobalKey<FormState>();
  final _supabaseService = SupabaseService();

  // Form values
  String _title = '';
  String _description = '';
  double? _estimatedValue;
  String _condition = 'new';
  int? _categoryId;
  String _locationCity = '';
  double _locationLat = 0.0;
  double _locationLon = 0.0;
  String? _wantsDescription;
  final List<String> _imageUrls = [];
  final List<int> _wantedCategoryIds = [];

  // Image picking
  final ImagePicker _picker = ImagePicker();
  List<XFile> _imageFiles = [];

  // Edit mode flags
  bool get _isEditing => widget.item != null;
  bool _isLoading = false;

  // Categories
  List<Category> _categories = [];
  bool _isLoadingCategories = true;

  @override
  void initState() {
    super.initState();
    _fetchCategories();

    if (_isEditing) {
      _initializeEditMode();
    } else {
      _getCurrentLocation();
    }
  }

  void _initializeEditMode() {
    final item = widget.item!;
    _title = item.title;
    _description = item.description;
    _estimatedValue = item.estimatedValue;
    _condition = item.condition;
    _categoryId = item.categoryId;
    _locationCity = item.locationCity;
    _locationLat = item.locationLat;
    _locationLon = item.locationLon;
    _wantsDescription = item.wantsDescription;

    // Existing images
    if (item.images != null) {
      _imageUrls.addAll(item.images!.map((e) => e.imageUrl));
    }

    // Existing wants (categories)
    if (item.wants != null) {
      _wantedCategoryIds.addAll(item.wants!.map((e) => e.categoryId));
    }
  }

  Future<void> _fetchCategories() async {
    try {
      final categoriesData = await _supabaseService.getCategories();
      final categories = categoriesData
          .map((data) => Category.fromJson(data))
          .toList();
      setState(() {
        _categories = List<Category>.from(categories);
        _isLoadingCategories = false;
      });
    } catch (e) {
      setState(() {
        _isLoadingCategories = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to load categories: $e')),
        );
      }
    }
  }

  Future<void> _getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Location services are disabled. Please enable GPS.'),
          ),
        );
      }
      return;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Location permission denied')),
          );
        }
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Location permission permanently denied. Please enable in settings.',
            ),
          ),
        );
      }
      return;
    }

    try {
      // Use HIGH accuracy for better location precision
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 15),
      );

      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      setState(() {
        _locationLat = position.latitude;
        _locationLon = position.longitude;
        // Try multiple fields for better city name
        _locationCity =
            placemarks.first.locality ??
            placemarks.first.subAdministrativeArea ??
            placemarks.first.administrativeArea ??
            'Unknown';
      });

      print('📍 Location: $_locationCity ($_locationLat, $_locationLon)');
    } catch (e) {
      print('❌ Location error: $e');
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Failed to get location: $e')));
      }
    }
  }

  Future<void> _pickImages() async {
    // PHASE 1: Request image permissions with rationale
    final hasPermission = await PermissionService.requestImagePermission(
      context,
      purpose: 'upload photos of your item',
    );

    // Graceful degradation: Exit if permission denied
    if (!hasPermission) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Photo permission required to add images'),
          ),
        );
      }
      return;
    }

    // Permission granted, proceed with image picking
    final List<XFile> selectedImages = await _picker.pickMultiImage();
    if (selectedImages.isNotEmpty) {
      setState(() {
        _imageFiles.addAll(selectedImages);
      });
    }
  }

  Future<void> _submitForm() async {
    // Validate wanted categories before form submission
    final categoriesError = FormValidators.validateWantedCategories(
      _wantedCategoryIds,
    );
    if (categoriesError != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(categoriesError), backgroundColor: Colors.red),
      );
      return;
    }

    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      setState(() => _isLoading = true);

      try {
        // Build update data - only include actual columns from items table
        final itemData = {
          'title': _title,
          'description': _description,
          'category_id': _categoryId,
          'condition': _condition,
          'estimated_value': _estimatedValue,
          'currency': 'IDR',
          'location_city': _locationCity,
          'location_lat': _locationLat,
          'location_lon': _locationLon,
          'wants_description': _wantsDescription,
        };

        if (_isEditing) {
          await _supabaseService.updateItem(widget.item!.id, itemData);

          // Upload each newly picked image once and link it to item_images
          final startOrder = _imageUrls.length;
          for (var i = 0; i < _imageFiles.length; i++) {
            final imageUrl = await _supabaseService.uploadItemImage(
              widget.item!.id,
              File(_imageFiles[i].path),
              startOrder + i,
            );
            _imageUrls.add(imageUrl);
          }

          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Barang berhasil diperbarui'),
                backgroundColor: Colors.green,
              ),
            );
          }
        } else {
          // Upload NEW images for new item
          for (var imageFile in _imageFiles) {
            final imageUrl = await _supabaseService.uploadImage(
              File(imageFile.path),
            );
            _imageUrls.add(imageUrl);
          }

          await _supabaseService.createItem(
            title: _title,
            description: _description,
            categoryId: _categoryId!,
            condition: _condition,
            estimatedValue: _estimatedValue,
            locationCity: _locationCity,
            locationLat: _locationLat,
            locationLon: _locationLon,
            wantsDescription: _wantsDescription,
            wantedCategoryIds: _wantedCategoryIds,
            imageUrls: _imageUrls,
          );
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Barang berhasil ditambahkan'),
                backgroundColor: Colors.green,
              ),
            );
          }
        }

        if (mounted) {
          Navigator.pop(context);
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Gagal ${_isEditing ? 'memperbarui' : 'menambahkan'} barang: $e',
              ),
            ),
          );
        }
      } finally {
        if (mounted) {
          setState(() => _isLoading = false);
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Edit Barang' : 'Tambah Barang Barter'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Center(
                child: Container(
                  constraints: BoxConstraints(
                    maxWidth: ResponsiveUtils.getMaxContentWidth(context),
                  ),
                  padding: ResponsiveUtils.getResponsivePadding(context),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Image uploader
                        _buildImageUploader(),
                        const SizedBox(height: AppSpacing.md),
                        // Title
                        TextFormField(
                          initialValue: _title,
                          decoration: const InputDecoration(
                            labelText: 'Nama / Judul Barang *',
                            hintText: 'Misal: Keyboard Mechanical Keychron K2',
                            helperText:
                                'Tulis judul barang yang jelas dan ringkas',
                          ),
                          maxLength: 100,
                          validator: FormValidators.validateTitle,
                          onSaved: (value) => _title = value!.trim(),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        // Description
                        TextFormField(
                          initialValue: _description,
                          decoration: const InputDecoration(
                            labelText: 'Deskripsi Barang *',
                            hintText: 'Jelaskan kondisi fisik, fungsi, kelengkapan, minus...',
                            helperText: 'Minimal 10 karakter',
                          ),
                          maxLines: 5,
                          maxLength: 2000,
                          validator: FormValidators.validateDescription,
                          onSaved: (value) => _description = value!.trim(),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        // Estimated Value in IDR
                        TextFormField(
                          initialValue: _estimatedValue != null
                              ? _estimatedValue!.toInt().toString()
                              : null,
                          decoration: const InputDecoration(
                            labelText: 'Perkiraan Nilai Barang (Rp)',
                            hintText: 'Opsional - misal: 250000',
                            helperText: 'Perkiraan harga acuan barang dalam Rupiah',
                            prefixText: 'Rp ',
                          ),
                          keyboardType: TextInputType.number,
                          validator: FormValidators.validateEstimatedValue,
                          onSaved: (value) {
                            if (value != null && value.trim().isNotEmpty) {
                              _estimatedValue = double.tryParse(value.trim());
                            } else {
                              _estimatedValue = null;
                            }
                          },
                        ),
                        const SizedBox(height: AppSpacing.md),
                        // Condition
                        _buildConditionSelector(),
                        const SizedBox(height: AppSpacing.md),
                        // Category
                        _buildCategorySelector(),
                        const SizedBox(height: AppSpacing.md),
                        // Location
                        _buildLocationPicker(),
                        const SizedBox(height: AppSpacing.md),
                        // Wants Description
                        TextFormField(
                          initialValue: _wantsDescription,
                          decoration: const InputDecoration(
                            labelText: 'Barang yang Dicari / Diinginkan',
                            hintText:
                                'Opsional - Misal: Cari monitor 24 inch atau raket badminton',
                            helperText: 'Jelaskan preferensi barang yang Anda terima',
                          ),
                          maxLines: 3,
                          maxLength: 500,
                          onSaved: (value) => _wantsDescription = value?.trim(),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        // Wanted Categories
                        _buildWantedCategoriesSelector(),
                        const SizedBox(height: AppSpacing.xl),
                        // Submit button with gradient
                        SizedBox(
                          width: double.infinity,
                          child: GradientButton(
                            text: _isEditing ? 'Simpan Perubahan' : 'Terbitkan Barang',
                            onPressed: _submitForm,
                            icon: _isEditing ? Icons.check : Icons.add,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
    );
  }

  Widget _buildImageUploader() {
    final totalImages = _imageUrls.length + _imageFiles.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Foto Barang', style: AppTextStyles.labelBold),
            Text(
              '$totalImages/5 Foto',
              style: AppTextStyles.caption.copyWith(color: Colors.grey[600]),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          'Upload 1 sampai 5 foto barang Anda agar lebih menarik',
          style: AppTextStyles.caption.copyWith(color: Colors.grey[500]),
        ),
        const SizedBox(height: AppSpacing.sm),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
          ),
          itemCount: totalImages < 5 ? totalImages + 1 : totalImages,
          itemBuilder: (context, index) {
            if (index == totalImages) {
              return GestureDetector(
                onTap: _pickImages,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                    border: Border.all(
                      color: Theme.of(context).primaryColor.withOpacity(0.4),
                      width: 1.5,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.add_a_photo_outlined,
                        color: Theme.of(context).primaryColor,
                        size: 28,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '+ Foto',
                        style: TextStyle(
                          fontSize: 12,
                          color: Theme.of(context).primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }

            // Display existing remote images first, then new local images
            if (index < _imageUrls.length) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.sm),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CachedNetworkImage(
                      imageUrl: _imageUrls[index],
                      fit: BoxFit.cover,
                      memCacheWidth: 600,
                      placeholder: (context, url) => Container(
                        color: Colors.grey[200],
                        child: const Center(
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      ),
                      errorWidget: (context, url, error) =>
                          const Center(child: Icon(Icons.broken_image)),
                    ),
                    Positioned(
                      right: 4,
                      top: 4,
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _imageUrls.removeAt(index);
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.black54,
                          ),
                          child: const Icon(
                            Icons.close,
                            size: 14,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            } else {
              final localIndex = index - _imageUrls.length;
              return ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.sm),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.file(
                      File(_imageFiles[localIndex].path),
                      fit: BoxFit.cover,
                    ),
                    Positioned(
                      right: 4,
                      top: 4,
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _imageFiles.removeAt(localIndex);
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.black54,
                          ),
                          child: const Icon(
                            Icons.close,
                            size: 14,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }
          },
        ),
      ],
    );
  }

  Widget _buildConditionSelector() {
    final conditionLabels = {
      'new': 'Baru (Brand New)',
      'like_new': 'Bekas Seperti Baru (Like New)',
      'good': 'Kondisi Baik (Good)',
      'fair': 'Cukup / Ada Minus (Fair)',
    };

    return DropdownButtonFormField<String>(
      decoration: const InputDecoration(labelText: 'Kondisi Barang *'),
      value: _condition,
      items: ['new', 'like_new', 'good', 'fair']
          .map(
            (condition) => DropdownMenuItem(
              value: condition,
              child: Text(conditionLabels[condition] ?? condition),
            ),
          )
          .toList(),
      onChanged: (value) => setState(() => _condition = value!),
    );
  }

  Widget _buildCategorySelector() {
    return DropdownButtonFormField<int>(
      decoration: const InputDecoration(labelText: 'Kategori Barang *'),
      value: _categoryId,
      items: _categories
          .map(
            (category) => DropdownMenuItem(
              value: category.id,
              child: Text(category.name),
            ),
          )
          .toList(),
      onChanged: (value) => setState(() => _categoryId = value),
      validator: (value) => value == null ? 'Silakan pilih kategori' : null,
    );
  }

  Widget _buildLocationPicker() {
    final hasLoc = _locationCity.isNotEmpty && _locationCity != 'Unknown';

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.location_on,
              color: Theme.of(context).primaryColor,
              size: 22,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Lokasi Barang', style: AppTextStyles.labelBold),
                const SizedBox(height: 2),
                Text(
                  hasLoc ? _locationCity : 'Lokasi belum disetel',
                  style: TextStyle(
                    color: hasLoc ? Colors.black87 : Colors.grey[600],
                    fontSize: 14,
                    fontWeight: hasLoc ? FontWeight.w600 : FontWeight.normal,
                  ),
                ),
              ],
            ),
          ),
          OutlinedButton.icon(
            onPressed: _getCurrentLocation,
            icon: const Icon(Icons.my_location, size: 16),
            label: Text(hasLoc ? 'Ubah' : 'Deteksi'),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.button),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWantedCategoriesSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Kategori Barang yang Dicari', style: AppTextStyles.labelBold),
        const SizedBox(height: AppSpacing.sm),
        Wrap(
          spacing: 8,
          children: _categories
              .map(
                (category) => FilterChip(
                  label: Text(category.name),
                  selected: _wantedCategoryIds.contains(category.id),
                  onSelected: (selected) {
                    setState(() {
                      if (selected) {
                        _wantedCategoryIds.add(category.id);
                      } else {
                        _wantedCategoryIds.remove(category.id);
                      }
                    });
                  },
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}
