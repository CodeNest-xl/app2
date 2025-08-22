import 'package:flutter/material.dart';

void main() => runApp(const App2());

class App2 extends StatelessWidget {
  const App2({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App2',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        scaffoldBackgroundColor: const Color(0xFFF6F6F9),
        useMaterial3: false,
      ),
      home: const WalletHomePage(),
    );
  }
}

class WalletHomePage extends StatefulWidget {
  const WalletHomePage({super.key});

  @override
  State<WalletHomePage> createState() => _WalletHomePageState();
}

class _WalletHomePageState extends State<WalletHomePage> {
  int _selectedIndex = 0;
  bool _balanceVisible = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        toolbarHeight: 88,
        title: Row(
          children: [
            const CircleAvatar(
              radius: 26,
              backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=47'),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('Welcome Back,', style: TextStyle(color: Colors.black54, fontSize: 14)),
                SizedBox(height: 4),
                Text('Victoria 👋', style: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold)),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none, color: Colors.black87),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            children: [
              // Balance box + buttons section
              _buildBalanceSection(),

              const SizedBox(height: 24),

              // Quick Actions
              _sectionTitle('Quick Actions'),
              const SizedBox(height: 12),
              const QuickActionsGrid(),

              const SizedBox(height: 24),

              // Recent Transactions
              _sectionTitle('Recent Transactions'),
              const SizedBox(height: 12),
              const TransactionList(count: 10),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF6C28F8),
        unselectedItemColor: Colors.grey,
        onTap: (i) => setState(() => _selectedIndex = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_bag_outlined), label: 'Buy'),
          BottomNavigationBarItem(icon: Icon(Icons.receipt_long_outlined), label: 'Bills'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Me'),
        ],
      ),
    );
  }

  Widget _buildBalanceSection() {
    return Column(
      children: [
        // Purple gradient balance box (centered contents)
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            gradient: const LinearGradient(
              colors: [Color(0xFF6C28F8), Color(0xFF9D50FF)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 4))],
          ),
          child: Column(
            children: [
              const Text('Available Balance', style: TextStyle(color: Colors.white70, fontSize: 14)),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _balanceVisible ? '₦1,000.00' : '••••••••',
                    style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(width: 10),
                  // eye icon to toggle visibility
                  InkWell(
                    onTap: () => setState(() => _balanceVisible = !_balanceVisible),
                    child: Icon(
                      _balanceVisible ? Icons.remove_red_eye : Icons.visibility_off,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        // Buttons: together they span exactly the same available width as the balance box
        Row(
          children: [
            Expanded(
              flex: 1,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.add, size: 20),
                label: const Text('Fund Wallet'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6C28F8),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 1,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.group_outlined, size: 20),
                label: const Text('Referrals'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _sectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
    );
  }
}

// ------------------- Quick Actions Grid -------------------
class QuickActionsGrid extends StatelessWidget {
  const QuickActionsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final actions = [
      {'icon': Icons.phone_android, 'label': 'Airtime'},
      {'icon': Icons.wifi, 'label': 'Data'},
      {'icon': Icons.lightbulb_outline, 'label': 'Electricity'},
      {'icon': Icons.account_balance_wallet, 'label': 'Wallet'},
      {'icon': Icons.tv, 'label': 'TV'},
      {'icon': Icons.water_drop, 'label': 'Water'},
      {'icon': Icons.directions_bus, 'label': 'Transport'},
      {'icon': Icons.more_horiz, 'label': 'More'},
    ];

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 2)),
        ],
      ),
      child: GridView.builder(
        itemCount: actions.length,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          mainAxisSpacing: 14,
          crossAxisSpacing: 14,
          childAspectRatio: 0.78,
        ),
        itemBuilder: (context, index) {
          final a = actions[index];
          return Column(
            children: [
              Container(
                height: 56,
                width: 56,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [
                    BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2))
                  ],
                ),
                child: Icon(a['icon'] as IconData, color: const Color(0xFF6C28F8)),
              ),
              const SizedBox(height: 6),
              Text(a['label'] as String, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12)),
            ],
          );
        },
      ),
    );
  }
}

// ------------------- Transactions List -------------------
class TransactionList extends StatelessWidget {
  final int count;
  const TransactionList({super.key, this.count = 10});

  @override
  Widget build(BuildContext context) {
    final items = List.generate(count, (i) {
      final credit = i % 2 == 1;
      return {
        'title': credit ? 'Wallet Funding' : 'Bought Airtime',
        'subtitle': credit ? 'Card ••3942' : 'MTN 0901•••',
        'amount': credit ? '+₦20,000' : '-₦1,000',
        'credit': credit,
      };
    });

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 2))],
      ),
      child: Column(
        children: [
          for (int i = 0; i < items.length; i++) ...[
            ListTile(
              leading: Container(
                height: 40,
                width: 40,
                decoration: BoxDecoration(color: const Color(0xFFEFEAFE), borderRadius: BorderRadius.circular(10)),
                child: const Icon(Icons.receipt_long, color: Color(0xFF6C28F8)),
              ),
              title: Text(items[i]['title'] as String, style: const TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Text(items[i]['subtitle'] as String, style: const TextStyle(color: Colors.grey)),
              trailing: Text(
                items[i]['amount'] as String,
                style: TextStyle(color: (items[i]['credit'] as bool) ? Colors.green : Colors.red, fontWeight: FontWeight.bold),
              ),
            ),
            if (i != items.length - 1) const Divider(height: 1),
          ],
        ],
      ),
    );
  }
}

