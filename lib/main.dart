import 'package:flutter/material.dart';

// ==========================================
// 🎨 PONKUDAM GOLD & DIAMOND THEME CONFIG
const Color kPrimaryColor = Color(0xFF0D3B2E); // Deep Emerald Green
const Color kAccentColor = Color(0xFFD4AF37);  // Premium Gold
const Color kBackgroundColor = Color(0xFFF8FAFC);
// ==========================================

void main() {
  runApp(const GoldDepositApp());
}

class GoldDepositApp extends StatefulWidget {
  const GoldDepositApp({super.key});

  @override
  State<GoldDepositApp> createState() => _GoldDepositAppState();
}

class _GoldDepositAppState extends State<GoldDepositApp> {
  double _baseGoldRate = 13740.00;
  double _gstPercentage = 3.0;
  String _adminPassword = "1234";

  void _updateSettings(double newRate, double newGst, String newPassword) {
    setState(() {
      _baseGoldRate = newRate;
      _gstPercentage = newGst;
      _adminPassword = newPassword;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ponkudam Gold Deposit Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: kPrimaryColor,
          primary: kPrimaryColor,
          secondary: kAccentColor,
        ),
        scaffoldBackgroundColor: kBackgroundColor,
        appBarTheme: const AppBarTheme(
          backgroundColor: kPrimaryColor,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 2,
        ),
      ),
      home: RoleSelectionScreen(
        baseGoldRate: _baseGoldRate,
        gstPercentage: _gstPercentage,
        adminPassword: _adminPassword,
        onUpdateSettings: _updateSettings,
      ),
    );
  }
}

String formatCurrentDate() {
  final now = DateTime.now();
  final day = now.day.toString().padLeft(2, '0');
  final month = now.month.toString().padLeft(2, '0');
  return '$day/$month/${now.year}';
}

class RoleSelectionScreen extends StatelessWidget {
  final double baseGoldRate;
  final double gstPercentage;
  final String adminPassword;
  final Function(double, double, String) onUpdateSettings;

  const RoleSelectionScreen({
    super.key,
    required this.baseGoldRate,
    required this.gstPercentage,
    required this.adminPassword,
    required this.onUpdateSettings,
  });

  void _openAdminLogin(BuildContext context) {
    final passController = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Admin Authentication'),
        content: TextField(
          controller: passController,
          obscureText: true,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Enter Admin PIN',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              passController.dispose();
              Navigator.pop(ctx);
            },
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: kPrimaryColor,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              if (passController.text == adminPassword) {
                passController.dispose();
                Navigator.pop(ctx);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => AdminScreen(
                      baseGoldRate: baseGoldRate,
                      gstPercentage: gstPercentage,
                      adminPassword: adminPassword,
                      onUpdateSettings: onUpdateSettings,
                    ),
                  ),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Incorrect Password / PIN!'),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
            child: const Text('Login'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'PONKUDAM GOLD & DIAMOND',
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.1),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // ==========================================
              // 🖼️ LOGO DISPLAY
              // ==========================================
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(
                  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTSeeM8eplpNtBPoD_3mJvWth2lMLieqNQkIqOBAnYdWA&s',
                  height: 120,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: kPrimaryColor.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.diamond_outlined,
                      size: 80,
                      color: kPrimaryColor,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Gold Deposit Calculator',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: kPrimaryColor,
                ),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kPrimaryColor,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SalesmanScreen(
                          baseGoldRate: baseGoldRate,
                          gstPercentage: gstPercentage,
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.point_of_sale),
                  label: const Text(
                    'SALESMAN PORTAL',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: kPrimaryColor,
                    side: const BorderSide(color: kPrimaryColor, width: 2),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () => _openAdminLogin(context),
                  icon: const Icon(Icons.admin_panel_settings),
                  label: const Text(
                    'ADMIN CONTROL PANEL',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SalesmanScreen extends StatefulWidget {
  final double baseGoldRate;
  final double gstPercentage;

  const SalesmanScreen({
    super.key,
    required this.baseGoldRate,
    required this.gstPercentage,
  });

  @override
  State<SalesmanScreen> createState() => _SalesmanScreenState();
}

class _SalesmanScreenState extends State<SalesmanScreen> {
  late TextEditingController _amountController;
  late TextEditingController _rateDisplayController;

  double _goldWeight = 0.0;
  double _effectiveRate = 0.0;
  bool _hasCalculated = false;

  @override
  void initState() {
    super.initState();
    _amountController = TextEditingController();
    _rateDisplayController = TextEditingController(
      text: widget.baseGoldRate.toStringAsFixed(2),
    );
  }

  @override
  void didUpdateWidget(covariant SalesmanScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.baseGoldRate != widget.baseGoldRate) {
      _rateDisplayController.text = widget.baseGoldRate.toStringAsFixed(2);
    }
  }

  @override
  void dispose() {
    _amountController.dispose();
    _rateDisplayController.dispose();
    super.dispose();
  }

  void _calculateDeposit() {
    final double amount = double.tryParse(_amountController.text) ?? 0.0;
    if (amount <= 0) return;

    final double effectiveRate = widget.baseGoldRate * (1 + (widget.gstPercentage / 100));
    final double weight = amount / effectiveRate;

    setState(() {
      _effectiveRate = effectiveRate;
      _goldWeight = weight;
      _hasCalculated = true;
    });
  }

  void _showReceiptDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Deposit Receipt'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Date: ${formatCurrentDate()}'),
            const Divider(),
            Text('Amount Received: ₹ ${_amountController.text}'),
            Text('Effective Rate: ₹ ${_effectiveRate.toStringAsFixed(2)} / g'),
            const SizedBox(height: 8),
            Text(
              'Gold Credited: ${_goldWeight.toStringAsFixed(3)} g',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Color(0xFF16A34A),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'SALESMAN PORTAL',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              elevation: 0,
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: Colors.grey.shade300),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      'PONKUDAM GOLD CALCULATOR',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: kPrimaryColor,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Date:', style: TextStyle(color: Colors.black87, fontSize: 15)),
                        Text(
                          formatCurrentDate(),
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _rateDisplayController,
                      enabled: false,
                      decoration: InputDecoration(
                        labelText: 'Gold Rate (₹/g) [Locked]',
                        prefixIcon: const Icon(Icons.lock_outline, size: 20),
                        prefixText: '₹ ',
                        filled: true,
                        fillColor: Colors.grey.shade100,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              elevation: 0,
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: Colors.grey.shade300),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextField(
                      controller: _amountController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: 'Amount Received (₹)',
                        prefixText: '₹ ',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 48,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: kPrimaryColor,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        onPressed: _calculateDeposit,
                        child: const Text(
                          'Calculate',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            if (_hasCalculated) ...[
              Card(
                elevation: 0,
                color: kPrimaryColor.withOpacity(0.05),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(color: kPrimaryColor.withOpacity(0.3)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Gold weight:',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          Text(
                            '${_goldWeight.toStringAsFixed(3)} g',
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF16A34A),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Effective gold rate:', style: TextStyle(fontSize: 14, color: Colors.black54)),
                          Text(
                            '₹ ${_effectiveRate.toStringAsFixed(2)}',
                            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: kPrimaryColor,
                        side: const BorderSide(color: kPrimaryColor),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      ),
                      onPressed: _showReceiptDialog,
                      icon: const Icon(Icons.share, size: 18),
                      label: const Text('Share'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kPrimaryColor,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      ),
                      onPressed: _showReceiptDialog,
                      icon: const Icon(Icons.receipt_long, size: 18),
                      label: const Text('Download PDF'),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class AdminScreen extends StatefulWidget {
  final double baseGoldRate;
  final double gstPercentage;
  final String adminPassword;
  final Function(double, double, String) onUpdateSettings;

  const AdminScreen({
    super.key,
    required this.baseGoldRate,
    required this.gstPercentage,
    required this.adminPassword,
    required this.onUpdateSettings,
  });

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  late TextEditingController _rateController;
  late TextEditingController _gstController;
  late TextEditingController _passController;

  @override
  void initState() {
    super.initState();
    _rateController = TextEditingController(text: widget.baseGoldRate.toString());
    _gstController = TextEditingController(text: widget.gstPercentage.toString());
    _passController = TextEditingController(text: widget.adminPassword);
  }

  @override
  void dispose() {
    _rateController.dispose();
    _gstController.dispose();
    _passController.dispose();
    super.dispose();
  }

  void _saveSettings() {
    final double newRate = double.tryParse(_rateController.text) ?? widget.baseGoldRate;
    final double newGst = double.tryParse(_gstController.text) ?? widget.gstPercentage;
    final String newPass = _passController.text.trim();

    widget.onUpdateSettings(
      newRate,
      newGst,
      newPass.isEmpty ? widget.adminPassword : newPass,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Settings saved successfully!'),
        backgroundColor: Colors.green,
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ADMIN CONTROL PANEL', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _rateController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Base Gold Rate (₹/g)',
                prefixText: '₹ ',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _gstController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'GST Percentage (%)',
                suffixText: '%',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _passController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Admin Password / PIN',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: kPrimaryColor,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                onPressed: _saveSettings,
                child: const Text('Save Settings', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}