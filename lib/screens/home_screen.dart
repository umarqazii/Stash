import 'package:flutter/material.dart';

import '../models/wishlist_item.dart';
import '../services/storage_service.dart';
import '../utils/amount_format.dart';
import '../widgets/item_form_dialog.dart';
import '../widgets/item_image.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<WishlistItem> items = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadItems();
  }

  Future<void> _loadItems() async {
    final loadedItems = await StorageService.loadItems();

    if (!mounted) return;

    setState(() {
      items = loadedItems;
      isLoading = false;
    });
  }

  Future<void> _saveItems() async {
    await StorageService.saveItems(items);
  }

  double get totalSaved {
    return items
        .where((item) => !item.isPurchased)
        .fold(0.0, (sum, item) => sum + item.totalSaved);
  }

  double get totalTarget {
    return items
        .where((item) => !item.isPurchased)
        .fold(0.0, (sum, item) => sum + item.price);
  }

  double get totalRemaining {
    return (totalTarget - totalSaved).clamp(0.0, double.infinity);
  }

  double get overallProgress {
    if (totalTarget <= 0) return 0.0;
    return (totalSaved / totalTarget).clamp(0.0, 1.0);
  }

  Future<void> _openItemForm({WishlistItem? item}) async {
    final result = await showModalBottomSheet<WishlistItem>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) => ItemFormDialog(item: item),
    );

    if (!mounted || result == null) return;

    setState(() {
      final index = items.indexWhere((e) => e.id == result.id);

      if (index == -1) {
        items.add(result);
      } else {
        items[index] = result;
      }
    });

    await _saveItems();
  }

  Future<void> _deleteItem(WishlistItem item) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete item?'),
        content: Text('Delete "${item.name}" from your wishlist?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (!mounted || confirmed != true) return;

    setState(() {
      items.removeWhere((e) => e.id == item.id);
    });

    await _saveItems();
  }

  Future<void> _togglePurchased(WishlistItem item) async {
    setState(() {
      item.isPurchased = !item.isPurchased;
    });

    await _saveItems();
  }

  Future<void> _reorderActiveItems(int oldIndex, int newIndex) async {
    final activeItems = items.where((e) => !e.isPurchased).toList();
    final purchasedItems = items.where((e) => e.isPurchased).toList();

    if (newIndex > oldIndex) {
      newIndex -= 1;
    }

    final moved = activeItems.removeAt(oldIndex);
    activeItems.insert(newIndex, moved);

    setState(() {
      items = [...activeItems, ...purchasedItems];
    });

    await _saveItems();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final activeItems = items.where((item) => !item.isPurchased).toList();
    final purchasedItems = items.where((item) => item.isPurchased).toList();

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: CustomScrollView(
              slivers: [
                PinnedHeaderSliver(
                  child: ColoredBox(
                    color: colors.surface,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
                      child: Row(
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: colors.primaryContainer,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Icon(
                              Icons.track_changes,
                              color: colors.primary,
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Expanded(
                            child: Text(
                              'Stash',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -1,
                              ),
                            ),
                          ),
                          if (!isLoading)
                            Tooltip(
                              message: 'Add item',
                              child: FilledButton(
                                onPressed: _openItemForm,
                                child: const Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.add, size: 18),
                                    SizedBox(width: 6),
                                    Text('Add item'),
                                  ],
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
                if (isLoading)
                  const SliverFillRemaining(
                    child: Center(child: CircularProgressIndicator()),
                  )
                else ...[
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
                    sliver: SliverToBoxAdapter(child: _summaryCard()),
                  ),
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(20, 14, 20, 12),
                    sliver: SliverToBoxAdapter(
                      child: _sectionHeader('To buy', activeItems.length),
                    ),
                  ),
                  if (activeItems.isEmpty)
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      sliver: SliverToBoxAdapter(child: _emptyState()),
                    )
                  else
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      sliver: SliverReorderableList(
                        itemCount: activeItems.length,
                        onReorder: _reorderActiveItems,
                        itemBuilder: (context, index) {
                          final item = activeItems[index];
                          return ReorderableDelayedDragStartListener(
                            key: ValueKey(item.id),
                            index: index,
                            child: _itemCard(
                              item,
                              dragIndex: index,
                              showGrip: activeItems.length > 1,
                            ),
                          );
                        },
                      ),
                    ),
                  if (purchasedItems.isNotEmpty) ...[
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(20, 22, 20, 12),
                      sliver: SliverToBoxAdapter(
                        child: _sectionHeader(
                          'Purchased',
                          purchasedItems.length,
                        ),
                      ),
                    ),
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      sliver: SliverList.builder(
                        itemCount: purchasedItems.length,
                        itemBuilder: (context, index) =>
                            _itemCard(purchasedItems[index]),
                      ),
                    ),
                  ],
                  const SliverToBoxAdapter(child: SizedBox(height: 24)),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _sectionHeader(String title, int count) {
    final colors = Theme.of(context).colorScheme;

    return Row(
      children: [
        Flexible(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
          ),
        ),
        const SizedBox(width: 9),
        DecoratedBox(
          decoration: BoxDecoration(
            color: colors.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
            child: Text(
              '$count',
              style: TextStyle(
                color: colors.onSurfaceVariant,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _emptyState() {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Column(
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              color: colors.primaryContainer,
              borderRadius: BorderRadius.circular(17),
            ),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Icon(
                items.isEmpty ? Icons.bookmark_add_outlined : Icons.check,
                color: colors.primary,
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            items.isEmpty
                ? 'Start with something you want'
                : 'You’re all caught up',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
          ),
          if (items.isEmpty) ...[
            const SizedBox(height: 6),
            Text(
              'Set a price and track what you’ve saved toward it.',
              textAlign: TextAlign.center,
              style: TextStyle(color: colors.onSurfaceVariant),
            ),
            const SizedBox(height: 12),
            TextButton.icon(
              onPressed: _openItemForm,
              icon: const Icon(Icons.arrow_forward, size: 18),
              label: const Text('Add your first item'),
            ),
          ],
        ],
      ),
    );
  }

  Widget _summaryCard() {
    const light = Color(0xFFFFF3EB);
    const muted = Color(0xFFF0CBC5);
    const coral = Color(0xFFFFAD98);
    final percent = (overallProgress * 100).round();

    return ClipRRect(
      borderRadius: BorderRadius.circular(26),
      child: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF382331), Color(0xFF653347)],
            begin: Alignment.bottomLeft,
            end: Alignment.topRight,
          ),
        ),
        child: Stack(
          children: [
            const Positioned(
              right: -35,
              top: -65,
              child: IgnorePointer(
                child: CustomPaint(size: Size(216, 216), painter: _TargetArt()),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'SAVINGS OVERVIEW',
                    style: TextStyle(
                      color: muted,
                      fontSize: 11,
                      letterSpacing: 2,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 13),
                  Text(
                    formatRupees(totalSaved),
                    style: const TextStyle(
                      color: light,
                      fontSize: 36,
                      letterSpacing: -1.5,
                      height: 1.12,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'saved of ${formatRupees(totalTarget)}',
                    style: const TextStyle(color: muted),
                  ),
                  const SizedBox(height: 23),
                  LinearProgressIndicator(
                    value: overallProgress,
                    semanticsLabel: 'Wishlist funded',
                    minHeight: 7,
                    borderRadius: BorderRadius.circular(8),
                    color: coral,
                    backgroundColor: const Color(0xFF805566),
                  ),
                  const SizedBox(height: 9),
                  Wrap(
                    spacing: 16,
                    runSpacing: 4,
                    children: [
                      Text(
                        '$percent% funded',
                        style: const TextStyle(
                          color: light,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        '${formatRupees(totalRemaining)} left to save',
                        style: const TextStyle(color: muted),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _itemCard(WishlistItem item, {int? dragIndex, bool showGrip = false}) {
    final colors = Theme.of(context).colorScheme;
    final purchased = item.isPurchased;
    final progressColor = purchased || item.progress >= 1
        ? const Color(0xFF38654E)
        : colors.primary;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20),
      side: BorderSide(color: colors.outlineVariant),
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: colors.surfaceContainerLowest,
        shape: shape,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => _openItemForm(item: item),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    ItemImage(
                      imageUrl: item.imageUrl,
                      imagePath: item.imagePath,
                      size: 52,
                      borderRadius: 14,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.name,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            formatRupees(item.price),
                            style: TextStyle(
                              color: colors.onSurfaceVariant,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (showGrip && dragIndex != null)
                      ReorderableDragStartListener(
                        index: dragIndex,
                        child: Tooltip(
                          message: 'Drag to reorder',
                          child: SizedBox(
                            width: 40,
                            height: 48,
                            child: Icon(
                              Icons.drag_indicator,
                              color: colors.outline,
                            ),
                          ),
                        ),
                      ),
                    _itemMenu(item),
                  ],
                ),
                const SizedBox(height: 13),
                LinearProgressIndicator(
                  value: purchased ? 1 : item.progress,
                  semanticsLabel: purchased ? 'Purchased' : 'Item funded',
                  minHeight: 5,
                  borderRadius: BorderRadius.circular(8),
                  color: progressColor,
                  backgroundColor: colors.surfaceContainerHighest,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    if (purchased) ...[
                      Icon(
                        Icons.check_circle_outline,
                        size: 16,
                        color: progressColor,
                      ),
                      const SizedBox(width: 5),
                    ],
                    Expanded(
                      child: Text(
                        purchased
                            ? 'Purchased'
                            : '${formatRupees(item.totalSaved)} saved · ${formatRupees(item.remaining)} left',
                        style: TextStyle(
                          color: purchased
                              ? progressColor
                              : colors.onSurfaceVariant,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    if (!purchased)
                      Text(
                        '${(item.progress * 100).round()}%',
                        style: TextStyle(
                          color: progressColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                  ],
                ),
                if (item.allocations.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      for (final allocation in item.allocations.entries)
                        DecoratedBox(
                          decoration: BoxDecoration(
                            color: colors.surfaceContainerLow,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 5,
                            ),
                            child: Text(
                              '${allocation.key} · ${formatRupees(allocation.value)}',
                              style: TextStyle(
                                fontSize: 11,
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _itemMenu(WishlistItem item) {
    return PopupMenuButton<String>(
      tooltip: 'Item options',
      icon: const Icon(Icons.more_horiz),
      onSelected: (value) {
        switch (value) {
          case 'purchase':
            _togglePurchased(item);
          case 'edit':
            _openItemForm(item: item);
          case 'delete':
            _deleteItem(item);
        }
      },
      itemBuilder: (context) => [
        PopupMenuItem(
          value: 'purchase',
          child: Text(
            item.isPurchased ? 'Mark as not purchased' : 'Mark as purchased',
          ),
        ),
        const PopupMenuItem(value: 'edit', child: Text('Edit')),
        const PopupMenuItem(value: 'delete', child: Text('Delete')),
      ],
    );
  }
}

class _TargetArt extends CustomPainter {
  const _TargetArt();

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final line = Paint()
      ..color = const Color(0x46FFB7A5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    for (final radius in [27.0, 48.0, 70.0, 92.0, 106.0]) {
      canvas.drawCircle(center, radius, line);
    }
    canvas.drawLine(center.translate(-106, 0), center.translate(106, 0), line);
    canvas.drawLine(center.translate(0, -106), center.translate(0, 106), line);
    final dot = Paint()..color = const Color(0xFFFFAD98);
    canvas.drawCircle(center, 4, dot);
    canvas.drawCircle(center.translate(-42, 56), 3, dot);
  }

  @override
  bool shouldRepaint(_TargetArt oldDelegate) => false;
}
