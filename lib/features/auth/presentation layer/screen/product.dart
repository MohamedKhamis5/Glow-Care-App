import 'package:flutter/material.dart';
 
class ProductDetailsScreen extends StatefulWidget {
  final Map<String, dynamic> product;
 
  const ProductDetailsScreen({super.key, required this.product});
 
  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}
 
class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  bool _liked = false;
  int _quantity = 1;
 
  final List<Map<String, dynamic>> _features = [
    {'icon': Icons.auto_awesome_outlined, 'label': 'تألق فوري'},
    {'icon': Icons.face_outlined, 'label': 'جميع أنواع البشرة'},
    {'icon': Icons.science_outlined, 'label': 'مختبر طبياً'},
    {'icon': Icons.eco_outlined, 'label': 'مكونات طبيعية'},
  ];
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF6F0),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildImageSection(context),
                    _buildDetailsSection(),
                  ],
                ),
              ),
            ),
            _buildBottomBar(),
          ],
        ),
      ),
    );
  }
 
  Widget _buildImageSection(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: 340,
          width: double.infinity,
          color: const Color(0xFFF3E8E8),
          child: Image.asset(
  widget.product['image'] ?? 'assets/images/p2.jpg',
  fit: BoxFit.cover,
  errorBuilder: (_, __, ___) => Container(
    color: const Color(0xFFF3E8E8),
    child: const Icon(
      Icons.image_outlined,
      size: 60,
      color: Color(0xFFC97A84),
    ),
  ),
),
        ),
 
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _circleButton(
                  icon: Icons.arrow_forward_ios_rounded,
                  onTap: () => Navigator.pop(context),
                ),
                _circleButton(
                  icon: _liked ? Icons.favorite : Icons.favorite_border,
                  iconColor: _liked ? const Color(0xFFC97A84) : const Color(0xFF2C1A1A),
                  onTap: () => setState(() => _liked = !_liked),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
 
  Widget _circleButton({
    required IconData icon,
    required VoidCallback onTap,
    Color iconColor = const Color(0xFF2C1A1A),
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Icon(icon, size: 18, color: iconColor),
      ),
    );
  }
 
  Widget _buildDetailsSection() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 4),
 
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        widget.product['price'] ?? '180',
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF2C1A1A),
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Padding(
                        padding: EdgeInsets.only(bottom: 6),
                        child: Text(
                          'ريال',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF2C1A1A),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const Text(
                    'شامل الضريبة',
                    style: TextStyle(fontSize: 12, color: Color(0xFF9A7A7A)),
                  ),
                ],
              ),
 
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3E8E8),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'العناية بالبشرة',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFB5606A),
                  ),
                ),
              ),
            ],
          ),
 
          const SizedBox(height: 12),
 
          Text(
            widget.product['name'] ?? 'سيروم النضارة بفيتامين سي',
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: Color(0xFF2C1A1A),
              height: 1.3,
            ),
          ),
 
          const SizedBox(height: 10),
 
          Row(
            children: [
              ...List.generate(
                5,
                (i) => Icon(
                  i < 4 ? Icons.star_rounded : Icons.star_half_rounded,
                  size: 18,
                  color: const Color(0xFFFFB800),
                ),
              ),
              const SizedBox(width: 6),
              const Text(
                '(124 تقييم)',
                style: TextStyle(fontSize: 12, color: Color(0xFF9A7A7A)),
              ),
            ],
          ),
 
          const SizedBox(height: 24),
 
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 2.4,
            children: _features
                .map((f) => _buildFeatureChip(f['icon'], f['label']))
                .toList(),
          ),
 
          const SizedBox(height: 16),
        ],
      ),
    );
  }
 
  Widget _buildFeatureChip(IconData icon, String label) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 20, color: const Color(0xFFC97A84)),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Color(0xFF2C1A1A),
            ),
          ),
        ],
      ),
    );
  }
 
  Widget _buildBottomBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.shopping_cart_outlined, size: 18),
              label: const Text(
                'أضافة إلى السلة',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFC97A84),
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),
          ),
 
          const SizedBox(width: 16),
 
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFFF3E8E8),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Row(
              children: [
                _qtyButton(
                  icon: Icons.add,
                  onTap: () => setState(() => _quantity++),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    '$_quantity',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF2C1A1A),
                    ),
                  ),
                ),
                _qtyButton(
                  icon: Icons.remove,
                  onTap: () {
                    if (_quantity > 1) setState(() => _quantity--);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
 
  Widget _qtyButton({required IconData icon, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 16, color: const Color(0xFF2C1A1A)),
      ),
    );
  }
}