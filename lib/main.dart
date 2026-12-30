import 'package:flutter/material.dart';
import 'product.dart';

void main() => runApp(const UniqloHomeApp());

class UniqloHomeApp extends StatelessWidget {
  const UniqloHomeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UNIQLO',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF2F2F2),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFE60012)),
        useMaterial3: true,
      ),
      home: const UniqloHomePage(),
    );
  }
}

class _BagItem {
  final Product product;
  final String colorLabel;
  final String size;
  int qty;

  _BagItem({
    required this.product,
    required this.colorLabel,
    required this.size,
    this.qty = 1,
  });

  int get subtotal => product.salePrice * qty;
}

class UniqloHomePage extends StatefulWidget {
  const UniqloHomePage({super.key});

  @override
  State<UniqloHomePage> createState() => _UniqloHomePageState();
}

class _UniqloHomePageState extends State<UniqloHomePage> {
  static const _tabs = ['All', 'Tops', 'Bottoms', 'Outerwear'];
  int _selectedTab = 0;

  final Map<String, String> _selectedColor = {};
  final Map<String, String> _selectedSize = {};
  final Set<String> _favorites = {};
  final List<_BagItem> _bag = [];

  @override
  void initState() {
    super.initState();
    for (final p in Product.homeItems) {
      _selectedColor[p.id] = p.colors.first.label;
      _selectedSize[p.id] = p.sizes.contains('M') ? 'M' : p.sizes.first;
    }
  }

  List<Product> get _visibleItems {
    final tab = _tabs[_selectedTab];
    if (tab == 'All') return Product.homeItems;
    return Product.homeItems.where((p) => p.category == tab).toList();
  }

  int get _totalBagQty => _bag.fold(0, (sum, item) => sum + item.qty);
  int get _totalBagPrice => _bag.fold(0, (sum, item) => sum + item.subtotal);

  void _addBag(Product p) {
    final color = _selectedColor[p.id] ?? p.colors.first.label;
    final size = _selectedSize[p.id] ?? p.sizes.first;

    setState(() {
      final idx = _bag.indexWhere(
        (e) => e.product.id == p.id && e.colorLabel == color && e.size == size,
      );
      if (idx >= 0) {
        _bag[idx].qty++;
      } else {
        _bag.add(_BagItem(product: p, colorLabel: color, size: size));
      }
    });

    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Added: ${p.name} ($size • $color)'),
        backgroundColor: const Color(0xFF1A1A1A),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _openBagSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(),
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'SHOPPING BAG ($_totalBagQty)',
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () => Navigator.pop(sheetContext),
                        ),
                      ],
                    ),
                    const Divider(height: 1),
                    const SizedBox(height: 10),
                    if (_bag.isEmpty)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 28),
                        child: Center(child: Text('Your bag is empty.')),
                      )
                    else
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxHeight: 320),
                        child: ListView.separated(
                          shrinkWrap: true,
                          itemCount: _bag.length,
                          separatorBuilder: (_, __) => const Divider(height: 14),
                          itemBuilder: (_, i) {
                            final item = _bag[i];
                            return Row(
                              children: [
                                SizedBox(
                                  width: 56,
                                  height: 70,
                                  child: Image.asset(
                                    item.product.imagePath,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, __, ___) => Container(
                                      color: const Color(0xFFF3F3F3),
                                      child: const Icon(Icons.checkroom_outlined),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.product.name,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 13,
                                        ),
                                      ),
                                      Text(
                                        '${item.size} • ${item.colorLabel}',
                                        style: TextStyle(
                                          fontSize: 11,
                                          color: Colors.grey.shade600,
                                        ),
                                      ),
                                      Text(
                                        '฿${item.subtotal}',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w800,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Row(
                                  children: [
                                    IconButton(
                                      icon: const Icon(Icons.remove_circle_outline, size: 20),
                                      onPressed: () {
                                        setState(() {
                                          if (item.qty > 1) {
                                            item.qty--;
                                          } else {
                                            _bag.removeAt(i);
                                          }
                                        });
                                        setSheetState(() {});
                                      },
                                    ),
                                    Text('${item.qty}',
                                        style: const TextStyle(fontWeight: FontWeight.bold)),
                                    IconButton(
                                      icon: const Icon(Icons.add_circle_outline, size: 20),
                                      onPressed: () {
                                        setState(() => item.qty++);
                                        setSheetState(() {});
                                      },
                                    ),
                                  ],
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                    const SizedBox(height: 14),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('SUBTOTAL',
                            style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 0.8)),
                        Text(
                          '฿$_totalBagPrice',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFFE60012),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      height: 46,
                      child: FilledButton(
                        onPressed: _bag.isEmpty
                            ? null
                            : () {
                                setState(() => _bag.clear());
                                Navigator.pop(sheetContext);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Order placed (demo).'),
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                              },
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFFE60012),
                          shape: const RoundedRectangleBorder(),
                        ),
                        child: const Text(
                          'CHECKOUT',
                          style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.2),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _openProductDetail(Product p) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(),
      builder: (_) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 110,
                    height: 140,
                    child: Image.asset(
                      p.imagePath,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: const Color(0xFFF3F3F3),
                        child: const Icon(Icons.checkroom_outlined, size: 36),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (p.tag.isNotEmpty)
                          Text(
                            p.tag,
                            style: const TextStyle(
                              color: Color(0xFFE60012),
                              fontWeight: FontWeight.w800,
                              fontSize: 11,
                            ),
                          ),
                        Text(
                          p.name,
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '฿${p.salePrice}',
                          style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w900),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Selected: ${_selectedSize[p.id]} • ${_selectedColor[p.id]}',
                          style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 46,
                child: FilledButton(
                  onPressed: () {
                    Navigator.pop(context);
                    _addBag(p);
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF1A1A1A),
                    shape: const RoundedRectangleBorder(),
                  ),
                  child: const Text('ADD TO BAG', style: TextStyle(fontWeight: FontWeight.w800)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = _visibleItems;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        titleSpacing: 14,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              color: const Color(0xFFE60012),
              child: const Text(
                'UNIQLO',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  fontSize: 13,
                  letterSpacing: 1.4,
                ),
              ),
            ),
            const SizedBox(width: 10),
            const Text(
              'LIFEWEAR',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.2,
              ),
            ),
          ],
        ),
        actions: [
          Badge(
            label: Text('$_totalBagQty'),
            isLabelVisible: _totalBagQty > 0,
            backgroundColor: const Color(0xFFE60012),
            child: IconButton(
              icon: const Icon(Icons.shopping_bag_outlined, color: Colors.black87),
              onPressed: _openBagSheet,
            ),
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: Column(
        children: [
          Container(
            color: Colors.white,
            height: 42,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _tabs.length,
              itemBuilder: (_, i) {
                final active = i == _selectedTab;
                return GestureDetector(
                  onTap: () => setState(() => _selectedTab = i),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: active ? const Color(0xFFE60012) : Colors.transparent,
                          width: 2.5,
                        ),
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      _tabs[i],
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: active ? FontWeight.w800 : FontWeight.w500,
                        color: active ? const Color(0xFFE60012) : Colors.black87,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: ListView.separated(
              itemCount: items.length + 1,
              separatorBuilder: (_, idx) => idx == 0
                  ? const SizedBox(height: 8)
                  : const Divider(height: 1, color: Color(0xFFECECEC)),
              itemBuilder: (_, idx) {
                if (idx == 0) {
                  return Container(
                    color: Colors.white,
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(18),
                          color: const Color(0xFF1A1A1A),
                          child: const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'NEW ARRIVALS & LIMITED OFFERS',
                                style: TextStyle(
                                  color: Color(0xFFE60012),
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 1.4,
                                ),
                              ),
                              SizedBox(height: 6),
                              Text(
                                'DENIM & KNIT ESSENTIALS',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'FEATURED ITEMS (${items.length})',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.8,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                final p = items[idx - 1];
                final activeColor = _selectedColor[p.id] ?? p.colors.first.label;
                final activeSize = _selectedSize[p.id] ?? p.sizes.first;
                final isFav = _favorites.contains(p.id);

                return Container(
                  color: Colors.white,
                  child: InkWell(
                    onTap: () => _openProductDetail(p),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 110,
                            height: 142,
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                Image.asset(
                                  p.imagePath,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => Container(
                                    color: const Color(0xFFF3F3F3),
                                    child: const Icon(Icons.checkroom_outlined, size: 32),
                                  ),
                                ),
                                if (p.hasDiscount)
                                  Positioned(
                                    left: 0,
                                    bottom: 0,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                      color: const Color(0xFFE60012),
                                      child: Text(
                                        '-${p.discountPercent}%',
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    ...p.colors.map((c) {
                                      final selected = c.label == activeColor;
                                      return GestureDetector(
                                        onTap: () => setState(() => _selectedColor[p.id] = c.label),
                                        child: Container(
                                          margin: const EdgeInsets.only(right: 5),
                                          padding: const EdgeInsets.all(1.5),
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              color: selected ? Colors.black : Colors.grey.shade300,
                                              width: selected ? 1.5 : 0.8,
                                            ),
                                          ),
                                          child: Container(width: 13, height: 13, color: c.color),
                                        ),
                                      );
                                    }),
                                    const Spacer(),
                                    GestureDetector(
                                      onTap: () => setState(() {
                                        if (!_favorites.remove(p.id)) _favorites.add(p.id);
                                      }),
                                      child: Icon(
                                        isFav ? Icons.favorite : Icons.favorite_border,
                                        size: 20,
                                        color: isFav ? const Color(0xFFE60012) : Colors.black87,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  activeColor,
                                  style: TextStyle(fontSize: 10.5, color: Colors.grey.shade600),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  p.name,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w600,
                                    height: 1.25,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Wrap(
                                  spacing: 4,
                                  runSpacing: 4,
                                  children: p.sizes.map((s) {
                                    final selected = s == activeSize;
                                    return GestureDetector(
                                      onTap: () => setState(() => _selectedSize[p.id] = s),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                        decoration: BoxDecoration(
                                          color: selected ? const Color(0xFF1A1A1A) : Colors.white,
                                          border: Border.all(
                                            color: selected ? const Color(0xFF1A1A1A) : Colors.grey.shade300,
                                          ),
                                        ),
                                        child: Text(
                                          s,
                                          style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w700,
                                            color: selected ? Colors.white : Colors.black87,
                                          ),
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        if (p.tag.isNotEmpty)
                                          Text(
                                            p.tag,
                                            style: const TextStyle(
                                              fontSize: 9.5,
                                              fontWeight: FontWeight.w800,
                                              color: Color(0xFFE60012),
                                            ),
                                          ),
                                        Row(
                                          children: [
                                            Text(
                                              '฿${p.salePrice}',
                                              style: TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.w900,
                                                color: p.hasDiscount
                                                    ? const Color(0xFFE60012)
                                                    : Colors.black,
                                              ),
                                            ),
                                            if (p.hasDiscount) ...[
                                              const SizedBox(width: 6),
                                              Text(
                                                '฿${p.price}',
                                                style: TextStyle(
                                                  fontSize: 11,
                                                  color: Colors.grey.shade500,
                                                  decoration: TextDecoration.lineThrough,
                                                ),
                                              ),
                                            ],
                                          ],
                                        ),
                                      ],
                                    ),
                                    const Spacer(),
                                    SizedBox(
                                      height: 30,
                                      child: OutlinedButton(
                                        onPressed: () => _addBag(p),
                                        style: OutlinedButton.styleFrom(
                                          foregroundColor: Colors.black,
                                          side: const BorderSide(color: Colors.black),
                                          shape: const RoundedRectangleBorder(),
                                          padding: const EdgeInsets.symmetric(horizontal: 10),
                                        ),
                                        child: const Text(
                                          '+ BAG',
                                          style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}