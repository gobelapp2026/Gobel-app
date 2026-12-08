import 'package:flutter/material.dart';

void main() => runApp(const GoBelApp());

class GoBelApp extends StatelessWidget {
  const GoBelApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GoBel',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF176B52)),
        scaffoldBackgroundColor: const Color(0xFFF7F8F6),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String city = 'Belagavi';
  int tab = 0;
  final searchController = TextEditingController();

  final services = const [
    Service('Food Delivery', '🍔', 'Meals from local hotels'),
    Service('Parcel Delivery', '📦', 'Send parcels nearby'),
    Service('Shopping', '🛍️', 'Shop local stores'),
    Service('Grocery', '🥦', 'Daily essentials'),
    Service('Auto & Cab', '🚕', 'Local rides'),
    Service('Jobs', '💼', 'Find local opportunities'),
  ];

  @override
  void dispose() { searchController.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text('GoBel', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: .4)),
        actions: [
          PopupMenuButton<String>(
            initialValue: city,
            onSelected: (value) => setState(() => city = value),
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'Belagavi', child: Text('Belagavi')),
              PopupMenuItem(value: 'Khanapur', child: Text('Khanapur')),
            ],
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Row(children: [const Icon(Icons.location_on_outlined), const SizedBox(width: 4), Text(city), const Icon(Icons.arrow_drop_down)]),
            ),
          ),
        ],
      ),
      body: tab == 0 ? _home() : _placeholder(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (value) => setState(() => tab = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.receipt_long_outlined), label: 'Orders'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _home() => ListView(
    padding: const EdgeInsets.all(16),
    children: [
      Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(color: const Color(0xFF176B52), borderRadius: BorderRadius.circular(22)),
        child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('ನಿಮ್ಮ ಊರಿನ ಸೇವೆಗಳು, ಒಂದೇ ಆ್ಯಪ್‌ನಲ್ಲಿ!', style: TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text('Shop local. Live local. GoBel.', style: TextStyle(color: Colors.white70, fontSize: 14)),
        ]),
      ),
      const SizedBox(height: 18),
      TextField(
        controller: searchController,
        decoration: InputDecoration(
          hintText: 'Search food, shops, services...',
          prefixIcon: const Icon(Icons.search),
          filled: true, fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
        ),
      ),
      const SizedBox(height: 22),
      const Text('Explore services', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
      const SizedBox(height: 12),
      GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: services.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 1.18),
        itemBuilder: (context, index) {
          final item = services[index];
          return InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: () => _showService(item),
            child: Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFFE8ECE8))),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
                Text(item.emoji, style: const TextStyle(fontSize: 30)),
                const SizedBox(height: 8),
                Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                const SizedBox(height: 3),
                Text(item.subtitle, style: TextStyle(color: Colors.grey.shade600, fontSize: 11)),
              ]),
            ),
          );
        },
      ),
      const SizedBox(height: 18),
      Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: const Color(0xFFFFF3D9), borderRadius: BorderRadius.circular(16)),
        child: const Row(children: [Icon(Icons.info_outline), SizedBox(width: 10), Expanded(child: Text('Demo version: orders, payments and live delivery are not connected yet.'))]),
      ),
    ],
  );

  Widget _placeholder() => Center(child: Text(tab == 1 ? 'Your orders will appear here.' : 'Profile and settings will appear here.', style: const TextStyle(fontSize: 16)));

  void _showService(Service service) {
    showModalBottomSheet(context: context, showDragHandle: true, builder: (_) => Padding(
      padding: const EdgeInsets.fromLTRB(22, 8, 22, 28),
      child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('${service.emoji}  ${service.name}', style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Text('${service.subtitle} in $city.'),
        const SizedBox(height: 12),
        const Text('This service is part of the GoBel prototype. We will connect real providers and booking after the first design is approved.'),
        const SizedBox(height: 16),
        SizedBox(width: double.infinity, child: FilledButton(onPressed: () => Navigator.pop(context), child: const Text('Got it'))),
      ]),
    ));
  }
}

class Service {
  final String name, emoji, subtitle;
  const Service(this.name, this.emoji, this.subtitle);
}
