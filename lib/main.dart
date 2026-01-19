import 'package:flutter/material.dart';

// --- 1. Data Model (เปลี่ยนเป็นอุปกรณ์คอมพิวเตอร์) ---
class PcPart {
  String id;
  String modelName; // ชื่อรุ่น เช่น RTX 4060
  String price;     // ราคา
  String type;      // ประเภท เช่น GPU, CPU

  PcPart({
    required this.id,
    required this.modelName,
    required this.price,
    required this.type,
  });
}

void main() {
  runApp(const PcStoreApp());
}

// --- 2. Main App (ธีมใหม่ Tech/Gaming) ---
class PcStoreApp extends StatefulWidget {
  const PcStoreApp({super.key});

  @override
  State<PcStoreApp> createState() => _PcStoreAppState();
}

class _PcStoreAppState extends State<PcStoreApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'IT Store Manager',
      debugShowCheckedModeBanner: false,
      // ปรับธีมให้ดูเป็น Tech (สีม่วง/น้ำเงิน)
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.grey[100],
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple, 
          brightness: Brightness.dark
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFF121212),
      ),
      themeMode: _themeMode,
      home: OnboardingScreen(toggleTheme: toggleTheme),
    );
  }
}

// --- 3. Onboarding (หน้าแนะนำแอปร้านคอม) ---
class OnboardingScreen extends StatefulWidget {
  final VoidCallback toggleTheme;
  const OnboardingScreen({super.key, required this.toggleTheme});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  void _nextPage() {
    if (_currentPage < 2) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutQuart,
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => StoreHomeScreen(toggleTheme: widget.toggleTheme)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // พื้นหลังดำให้ดูเท่
      body: Stack(
        children: [
          PageView(
            controller: _pageController,
            onPageChanged: (index) => setState(() => _currentPage = index),
            children: [
              _buildPage(
                image: Icons.computer, 
                title: "Build Your Dream PC", 
                subtitle: "Manage specs and inventory easily.",
                gradientColors: [Colors.purple, Colors.blue],
              ),
              _buildPage(
                image: Icons.attach_money, 
                title: "Track Price", 
                subtitle: "Monitor component prices effectively.",
                gradientColors: [Colors.blue, Colors.cyan],
              ),
              _buildPage(
                image: Icons.layers, 
                title: "Organize Parts", 
                subtitle: "Drag to reorder priority. Swipe to manage.",
                gradientColors: [Colors.orange, Colors.redAccent],
              ),
            ],
          ),
          // ปุ่มควบคุมแบบใหม่ (Tech Style)
          Positioned(
            bottom: 50,
            left: 30,
            right: 30,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Dots Indicator
                Row(
                  children: List.generate(3, (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(horizontal: 5),
                    width: _currentPage == index ? 25 : 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: _currentPage == index ? Colors.white : Colors.white24,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  )),
                ),
                // Next Button
                FloatingActionButton(
                  onPressed: _nextPage,
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                  child: Icon(_currentPage == 2 ? Icons.rocket_launch : Icons.arrow_forward_ios),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildPage({required IconData image, required String title, required String subtitle, required List<Color> gradientColors}) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: gradientColors,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(0.2),
            ),
            child: Icon(image, size: 100, color: Colors.white),
          ),
          const SizedBox(height: 40),
          Text(title, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 15),
          Text(subtitle, style: const TextStyle(fontSize: 16, color: Colors.white70)),
        ],
      ),
    );
  }
}

// --- 4. Home Screen (หน้าหลัก - เปลี่ยน Layout ไม่ให้เหมือนเดิม) ---
class StoreHomeScreen extends StatefulWidget {
  final VoidCallback toggleTheme;
  const StoreHomeScreen({super.key, required this.toggleTheme});

  @override
  State<StoreHomeScreen> createState() => _StoreHomeScreenState();
}

class _StoreHomeScreenState extends State<StoreHomeScreen> {
  // ข้อมูล Mock Data เป็นอุปกรณ์คอม
  List<PcPart> parts = [
    PcPart(id: '1', modelName: 'RTX 4060 Ti', price: '14,500', type: 'GPU'),
    PcPart(id: '2', modelName: 'Intel Core i5-13500', price: '8,900', type: 'CPU'),
    PcPart(id: '3', modelName: 'Kingston Fury 16GB', price: '1,890', type: 'RAM'),
  ];

  void _onReorder(int oldIndex, int newIndex) {
    setState(() {
      if (newIndex > oldIndex) newIndex -= 1;
      final item = parts.removeAt(oldIndex);
      parts.insert(newIndex, item);
    });
  }

  void _removePart(String id) {
    setState(() => parts.removeWhere((p) => p.id == id));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PC SPECS BUILDER', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.5)),
        actions: [
          IconButton(onPressed: widget.toggleTheme, icon: const Icon(Icons.dark_mode_outlined))
        ],
      ),
      body: ReorderableListView(
        padding: const EdgeInsets.all(16),
        onReorder: _onReorder,
        children: [
          for (final part in parts)
            // ใช้ Container แทน Card เดิม เพื่อเปลี่ยนหน้าตา
            Dismissible(
              key: ValueKey(part.id),
              background: Container(
                margin: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(color: Colors.red.shade400, borderRadius: BorderRadius.circular(12)),
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.only(left: 20),
                child: const Icon(Icons.delete_outline, color: Colors.white, size: 30),
              ),
              secondaryBackground: Container(
                margin: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(color: Colors.green.shade400, borderRadius: BorderRadius.circular(12)),
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.only(right: 20),
                child: const Icon(Icons.check_circle_outline, color: Colors.white, size: 30),
              ),
              onDismissed: (direction) => _removePart(part.id),
              child: Container(
                key: ValueKey(part.id),
                margin: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(15), // ขอบมนกว่าเดิม
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))
                  ],
                  border: Border.all(color: Colors.grey.withOpacity(0.2)),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  // เปลี่ยนไอคอนตามประเภท
                  leading: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.deepPurple.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(_getIconForType(part.type), color: Colors.deepPurple),
                  ),
                  title: Text(part.modelName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  subtitle: Text(part.type, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text("฿${part.price}", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black87)),
                  ),
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => PartDetailScreen(part: part))),
                ),
              ),
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final result = await Navigator.push(context, MaterialPageRoute(builder: (_) => const AddPartScreen()));
          if (result != null && result is PcPart) setState(() => parts.add(result));
        },
        label: const Text("Add Component"),
        icon: const Icon(Icons.add_box),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
    );
  }

  IconData _getIconForType(String type) {
    switch (type) {
      case 'GPU': return Icons.videogame_asset;
      case 'CPU': return Icons.developer_board;
      case 'RAM': return Icons.memory;
      default: return Icons.computer;
    }
  }
}

// --- 5. Add Screen (ฟอร์มใหม่) ---
class AddPartScreen extends StatefulWidget {
  const AddPartScreen({super.key});

  @override
  State<AddPartScreen> createState() => _AddPartScreenState();
}

class _AddPartScreenState extends State<AddPartScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();
  String _type = 'CPU';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add New Part')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Hardware Info", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              // ใช้ InputDecoration แบบมีขอบ (Outline) ให้ดูโปรขึ้น
              TextFormField(
                controller: _nameCtrl,
                decoration: const InputDecoration(
                  labelText: 'Model Name', 
                  hintText: 'e.g. RTX 4070',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.text_fields),
                ),
                validator: (v) => v!.isEmpty ? 'Please enter model name' : null,
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _priceCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Price (THB)', 
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.attach_money),
                ),
                validator: (v) => v!.isEmpty ? 'Please enter price' : null,
              ),
              const SizedBox(height: 20),
              DropdownButtonFormField<String>(
                value: _type,
                decoration: const InputDecoration(
                  labelText: 'Component Type', 
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.category),
                ),
                items: ['CPU', 'GPU', 'RAM', 'SSD', 'PSU', 'Case']
                    .map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
                onChanged: (v) => setState(() => _type = v!),
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      Navigator.pop(context, PcPart(
                        id: DateTime.now().toString(),
                        modelName: _nameCtrl.text,
                        price: _priceCtrl.text,
                        type: _type,
                      ));
                    }
                  },
                  child: const Text('SAVE TO INVENTORY', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

// --- 6. Detail Screen (หน้ารายละเอียด) ---
class PartDetailScreen extends StatelessWidget {
  final PcPart part;
  const PartDetailScreen({super.key, required this.part});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200], // เปลี่ยนพื้นหลัง
      appBar: AppBar(title: const Text('Component Detail')),
      body: Center(
        child: Container(
          width: MediaQuery.of(context).size.width * 0.85,
          padding: const EdgeInsets.all(30),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, 10))
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 40,
                backgroundColor: Colors.deepPurple.shade50,
                child: Icon(Icons.computer, size: 50, color: Colors.deepPurple),
              ),
              const SizedBox(height: 20),
              Text(part.modelName, textAlign: TextAlign.center, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                decoration: BoxDecoration(color: Colors.black12, borderRadius: BorderRadius.circular(20)),
                child: Text(part.type, style: const TextStyle(fontWeight: FontWeight.bold)),
              ),
              const Divider(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Price: ", style: TextStyle(fontSize: 18, color: Colors.grey)),
                  Text("฿${part.price}", style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.green)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}