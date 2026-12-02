import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../models/wishlist_item.dart';
import '../utils/amount_format.dart';
import 'item_image.dart';

enum _ImageSourceType { url, device }

class ItemFormDialog extends StatefulWidget {
  final WishlistItem? item;

  const ItemFormDialog({super.key, this.item});

  @override
  State<ItemFormDialog> createState() => _ItemFormDialogState();
}

class _ItemFormDialogState extends State<ItemFormDialog> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _imageController;
  late final TextEditingController _priceController;
  final TextEditingController _newAccountController = TextEditingController();
  final TextEditingController _newAmountController = TextEditingController();
  final ImagePicker _picker = ImagePicker();

  late _ImageSourceType _imageSourceType;
  String? _imagePath;

  /// Account name to the raw amount text. Each row owns its own controller.
  final Map<String, String> _allocations = {};

  @override
  void initState() {
    super.initState();

    final item = widget.item;

    _nameController = TextEditingController(text: item?.name ?? '');
    _imageController = TextEditingController(text: item?.imageUrl ?? '');
    _priceController = TextEditingController(
      text: item == null ? '' : formatAmount(item.price),
    );
    _imagePath = item?.imagePath;
    _imageSourceType = (_imagePath != null && _imagePath!.isNotEmpty)
        ? _ImageSourceType.device
        : _ImageSourceType.url;

    item?.allocations.forEach((account, amount) {
      _allocations[account] = formatAmount(amount);
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _imageController.dispose();
    _priceController.dispose();
    _newAccountController.dispose();
    _newAmountController.dispose();
    super.dispose();
  }

  InputDecoration _inputDecoration({
    required String label,
    String? hint,
    String? prefixText,
    IconData? prefixIcon,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    return InputDecoration(
      labelText: label,
      hintText: hint,
      prefixText: prefixText,
      prefixIcon: prefixIcon != null ? Icon(prefixIcon, size: 20) : null,
      filled: true,
      fillColor: colorScheme.surfaceContainerLowest,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: colorScheme.outlineVariant),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: colorScheme.outlineVariant),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
    );
  }

  double _previewAmount(String text) {
    final amount = parseAmount(text.trim());
    return amount != null && amount.isFinite && amount > 0 ? amount : 0;
  }

  double _allocationTotal() {
    final existing = _allocations.values.fold(0.0, (sum, text) {
      return sum + _previewAmount(text);
    });
    final pendingAmount = _newAccountController.text.trim().isNotEmpty
        ? _previewAmount(_newAmountController.text)
        : 0.0;
    return existing + pendingAmount;
  }

  void _addAllocation() {
    final accountName = _newAccountController.text.trim();
    if (accountName.isEmpty) {
      _showError('Enter an account name.');
      return;
    }
    if (_allocations.containsKey(accountName)) {
      _showError('"$accountName" is already added.');
      return;
    }

    final rawAmount = _newAmountController.text.trim();
    final amount = rawAmount.isEmpty ? 0.0 : parseAmount(rawAmount);
    if (amount == null || !amount.isFinite || amount < 0) {
      _showError('Enter a valid amount.');
      return;
    }

    setState(() {
      _allocations[accountName] = formatAmount(amount);
      _newAccountController.clear();
      _newAmountController.clear();
    });
  }

  void _removeAccount(String account) {
    setState(() {
      _allocations.remove(account);
    });
  }

  Future<void> _pickDeviceImage() async {
    try {
      final picked = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1024,
        imageQuality: 85,
      );
      if (picked == null || !mounted) return;

      final docsDir = await getApplicationDocumentsDirectory();
      final imagesDir = Directory(p.join(docsDir.path, 'item_images'));
      if (!await imagesDir.exists()) {
        await imagesDir.create(recursive: true);
      }

      final ext = p.extension(picked.path).isEmpty
          ? '.jpg'
          : p.extension(picked.path);
      final fileName = '${DateTime.now().millisecondsSinceEpoch}$ext';
      final savedFile = await File(
        picked.path,
      ).copy(p.join(imagesDir.path, fileName));

      if (!mounted) return;
      setState(() {
        _imagePath = savedFile.path;
      });
    } catch (e) {
      if (!mounted) return;
      _showError('Could not pick image: $e');
    }
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final price = parseAmount(_priceController.text.trim())!;
    final allocations = <String, double>{};

    for (final entry in _allocations.entries) {
      final rawAmount = entry.value.trim();
      final amount = rawAmount.isEmpty ? 0.0 : parseAmount(rawAmount);

      if (amount == null || !amount.isFinite || amount < 0) {
        _showError('Enter a valid amount for "${entry.key}".');
        return;
      }

      if (amount > 0) {
        allocations[entry.key] = amount;
      }
    }

    // Include any pending inline entry if the user didn't tap Add first.
    final pendingAccount = _newAccountController.text.trim();
    if (pendingAccount.isNotEmpty) {
      final rawPending = _newAmountController.text.trim();
      final pendingAmount = rawPending.isEmpty ? 0.0 : parseAmount(rawPending);
      if (pendingAmount == null ||
          !pendingAmount.isFinite ||
          pendingAmount < 0) {
        _showError('Enter a valid amount for "$pendingAccount".');
        return;
      }
      if (pendingAmount > 0) {
        allocations[pendingAccount] = pendingAmount;
      }
    }

    final useUrl = _imageSourceType == _ImageSourceType.url;
    final trimmedUrl = _imageController.text.trim();

    final item = WishlistItem(
      id: widget.item?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
      name: _nameController.text.trim(),
      imageUrl: useUrl && trimmedUrl.isNotEmpty ? trimmedUrl : null,
      imagePath: !useUrl ? _imagePath : null,
      price: price,
      allocations: allocations,
      isPurchased: widget.item?.isPurchased ?? false,
    );

    Navigator.pop(context, item);
  }

  void _showError(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final total = _allocationTotal();
    final targetPrice = _previewAmount(_priceController.text);
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        widget.item == null ? 'Add item' : 'Edit item',
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.7,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close),
                      tooltip: 'Close',
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                TextFormField(
                  controller: _nameController,
                  textInputAction: TextInputAction.next,
                  decoration: _inputDecoration(
                    label: 'Item name',
                    hint: 'e.g. Headphones',
                    prefixIcon: Icons.shopping_bag_outlined,
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Enter an item name';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),

                TextFormField(
                  controller: _priceController,
                  inputFormatters: const [AmountInputFormatter()],
                  keyboardType: TextInputType.number,
                  onChanged: (_) => setState(() {}),
                  decoration: _inputDecoration(
                    label: 'Target price (Rs.)',
                    hint: '85,000',
                    prefixText: 'Rs. ',
                    prefixIcon: Icons.payments_outlined,
                  ),
                  validator: (value) {
                    final price = parseAmount(value ?? '');
                    if (price == null || !price.isFinite || price <= 0) {
                      return 'Enter a valid price';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainerLowest,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: colorScheme.outlineVariant),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Item image (optional)',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 10),
                      SegmentedButton<_ImageSourceType>(
                        segments: const [
                          ButtonSegment(
                            value: _ImageSourceType.url,
                            label: Text('Image URL'),
                          ),
                          ButtonSegment(
                            value: _ImageSourceType.device,
                            label: Text('From device'),
                          ),
                        ],
                        showSelectedIcon: false,
                        selected: {_imageSourceType},
                        onSelectionChanged: (selection) {
                          setState(() {
                            _imageSourceType = selection.first;
                          });
                        },
                      ),
                      const SizedBox(height: 12),
                      if (_imageSourceType == _ImageSourceType.url)
                        Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                controller: _imageController,
                                keyboardType: TextInputType.url,
                                onChanged: (_) => setState(() {}),
                                decoration: _inputDecoration(
                                  label: 'Image URL (optional)',
                                  hint: 'https://...',
                                ),
                              ),
                            ),
                            if (_imageController.text.trim().isNotEmpty) ...[
                              const SizedBox(width: 10),
                              ItemImage(
                                imageUrl: _imageController.text.trim(),
                                size: 48,
                                borderRadius: 10,
                              ),
                            ],
                          ],
                        )
                      else
                        Row(
                          children: [
                            ItemImage(
                              imagePath: _imagePath,
                              size: 52,
                              borderRadius: 12,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: FilledButton.tonalIcon(
                                onPressed: _pickDeviceImage,
                                icon: const Icon(Icons.photo_library_outlined),
                                label: Text(
                                  _imagePath == null
                                      ? 'Choose image'
                                      : 'Change image',
                                ),
                              ),
                            ),
                            if (_imagePath != null)
                              IconButton(
                                onPressed: () {
                                  setState(() {
                                    _imagePath = null;
                                  });
                                },
                                icon: const Icon(Icons.close),
                                tooltip: 'Remove image',
                              ),
                          ],
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                Wrap(
                  spacing: 10,
                  runSpacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    const Text(
                      'Account allocations',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        '${formatRupees(total)} saved',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: colorScheme.onPrimaryContainer,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: colorScheme.outlineVariant),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (_allocations.isEmpty)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Text(
                            'Add an account and amount below to track savings.',
                            style: TextStyle(
                              fontSize: 12,
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                      for (final entry in _allocations.entries)
                        _AllocationRow(
                          key: ValueKey(entry.key),
                          account: entry.key,
                          initialAmount: entry.value,
                          onChanged: (value) {
                            setState(() => _allocations[entry.key] = value);
                          },
                          onRemove: () => _removeAccount(entry.key),
                        ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            flex: 3,
                            child: TextField(
                              controller: _newAccountController,
                              textInputAction: TextInputAction.next,
                              onChanged: (_) => setState(() {}),
                              decoration: _inputDecoration(
                                label: 'Account',
                                hint: 'HBL, Cash',
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            flex: 2,
                            child: TextField(
                              controller: _newAmountController,
                              inputFormatters: const [AmountInputFormatter()],
                              keyboardType: TextInputType.number,
                              textInputAction: TextInputAction.done,
                              onChanged: (_) => setState(() {}),
                              onSubmitted: (_) => _addAllocation(),
                              decoration: _inputDecoration(
                                label: 'Amount',
                                prefixText: 'Rs. ',
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          IconButton.filled(
                            onPressed: _addAllocation,
                            icon: const Icon(Icons.add),
                            tooltip: 'Add account',
                          ),
                        ],
                      ),
                      if (targetPrice > 0) ...[
                        const SizedBox(height: 12),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(999),
                          child: LinearProgressIndicator(
                            value: (total / targetPrice).clamp(0.0, 1.0),
                            minHeight: 6,
                            backgroundColor:
                                colorScheme.surfaceContainerHighest,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),

                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text('Cancel'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 2,
                      child: FilledButton(
                        onPressed: _save,
                        style: FilledButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text('Save item'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AllocationRow extends StatefulWidget {
  final String account;
  final String initialAmount;
  final ValueChanged<String> onChanged;
  final VoidCallback onRemove;

  const _AllocationRow({
    super.key,
    required this.account,
    required this.initialAmount,
    required this.onChanged,
    required this.onRemove,
  });

  @override
  State<_AllocationRow> createState() => _AllocationRowState();
}

class _AllocationRowState extends State<_AllocationRow> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialAmount);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.fromLTRB(12, 6, 4, 6),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Row(
        children: [
          Icon(
            Icons.account_balance_wallet_outlined,
            size: 18,
            color: colorScheme.primary,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              widget.account,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 115,
            child: TextField(
              controller: _controller,
              inputFormatters: const [AmountInputFormatter()],
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                isDense: true,
                hintText: '0',
                prefixText: 'Rs. ',
                border: InputBorder.none,
              ),
              onChanged: widget.onChanged,
            ),
          ),
          IconButton(
            onPressed: widget.onRemove,
            icon: Icon(
              Icons.delete_outline,
              size: 18,
              color: colorScheme.onSurfaceVariant,
            ),
            tooltip: 'Remove account',
          ),
        ],
      ),
    );
  }
}
