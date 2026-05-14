import 'package:flutter/material.dart';
import 'package:glow_care/features/auth/presentation%20layer/screen/home.dart';
import 'package:glow_care/features/auth/presentation%20layer/screen/setting.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
 
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}
 
class _ProfileScreenState extends State<ProfileScreen> {
  int _selectedNav = 2;
 
  final List<Map<String, dynamic>> _orders = [
    {
      'id': 'GL-5032',
      'date': '12 مارس 2024',
      'price': '245',
      'status': 'تم التوصيل',
      'statusColor': Color(0xFF4CAF50),
      'icon': Icons.inventory_2_outlined,
    },
    {
      'id': 'GL-4981',
      'date': '28 فبراير 2024',
      'price': '180',
      'status': 'قيد التنفيذ',
      'statusColor': Color(0xFFFF9800),
      'icon': Icons.local_shipping_outlined,
    },
    {
      'id': 'GL-4820',
      'date': '15 فبراير 2024',
      'price': '320',
      'status': 'تم التوصيل',
      'statusColor': Color(0xFF4CAF50),
      'icon': Icons.shopping_bag_outlined,
    },
  ];
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF6F0),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFDF6F0),
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.shopping_bag_outlined, color: Color(0xFF2C1A1A)),
          onPressed: () {},
        ),
        title: const Text(
          'Glow Care',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Color(0xFF2C1A1A),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.eco_outlined, color: Color(0xFF2C1A1A)),
            onPressed: () {},
          ),
        ],
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 16),
              _buildProfileHeader(),
              const SizedBox(height: 20),
              _buildEditButton(),
              const SizedBox(height: 28),
              _buildOrdersSection(),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }
 
  Widget _buildProfileHeader() {
    return Column(
      children: [
        Stack(
          children: [
            Container(
              width: 90,
              height: 90,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFC97A84), width: 3),
                image: const DecorationImage(
                  image: AssetImage(
                    'assets/images/profile.jpg',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              child: Container(
                width: 28,
                height: 28,
                decoration: const BoxDecoration(
                  color: Color(0xFFC97A84),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.edit, size: 14, color: Colors.white),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        const Text(
          'أمل أحمد',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Color(0xFF2C1A1A),
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'amal@example.com',
          style: TextStyle(
            fontSize: 13,
            color: Color(0xFF9A7A7A),
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFFF3E8E8),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text(
            'تاريخ الانضمام: يناير 2024',
            style: TextStyle(
              fontSize: 12,
              color: Color(0xFFB5606A),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
 
  Widget _buildEditButton() {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton.icon(
        onPressed: () {},
        icon: const Icon(Icons.manage_accounts_outlined, size: 20),
        label: const Text(
          'تعديل الملف الشخصي',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF6B3A3A),
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
      ),
    );
  }
 
  Widget _buildOrdersSection() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextButton(
              onPressed: () {},
              child: const Text(
                'عرض الكل',
                style: TextStyle(
                  fontSize: 13,
                  color: Color(0xFFC97A84),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const Text(
              'طلباتي السابقة',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Color(0xFF2C1A1A),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Column(
          children: List.generate(
            _orders.length,
            (i) => _buildOrderCard(_orders[i]),
          ),
        ),
      ],
    );
  }
 
  Widget _buildOrderCard(Map<String, dynamic> order) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: const Color(0xFFF3E8E8),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              order['icon'] as IconData,
              color: const Color(0xFFC97A84),
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'طلب #${order['id']}',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF2C1A1A),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  order['date'],
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF9A7A7A),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: (order['statusColor'] as Color).withOpacity(0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  order['status'],
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: order['statusColor'] as Color,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${order['price']} ر.س',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF2C1A1A),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
 
  Widget _buildBottomNav() {
    final items = [
      {'icon': Icons.home_rounded, 'label': 'الرئيسية'},
      {'icon': Icons.store_outlined, 'label': 'المنجر'},
      {'icon': Icons.person_outline, 'label': 'حسابي'},
      {'icon': Icons.settings_outlined, 'label': 'الإعدادات'},
    ];
 
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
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
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(items.length, (i) {
                final selected = _selectedNav == i;
                return GestureDetector(
                  onTap: () {
                    if (i == 0) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => const HomeScreen()),
                      );
                    } else if (i == 3) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => const SettingsScreen()),
                      );
                    } else {
                      setState(() => _selectedNav = i);
                    }
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: selected
                          ? const Color(0xFFC97A84)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          items[i]['icon'] as IconData,
                          size: 20,
                          color: selected
                              ? Colors.white
                              : const Color(0xFF9A7A7A),
                        ),
                        if (selected) ...[
                          const SizedBox(width: 6),
                          Text(
                            items[i]['label'] as String,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}