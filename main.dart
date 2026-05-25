import 'package:flutter/material.dart';
import 'dart:math' as math;

void main() {
  runApp(const CuroAnalyticsApp());
}

// ─────────────────────────────────────────────
// APP ROOT
// ─────────────────────────────────────────────
class CuroAnalyticsApp extends StatefulWidget {
  const CuroAnalyticsApp({super.key});
  @override
  State<CuroAnalyticsApp> createState() => _CuroAnalyticsAppState();
}

class _CuroAnalyticsAppState extends State<CuroAnalyticsApp> {
  ThemeMode _themeMode = ThemeMode.dark;

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Curo Analytics',
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      home: DashboardRoot(
        isDark: _themeMode == ThemeMode.dark,
        onToggleTheme: _toggleTheme,
      ),
    );
  }
}

// ─────────────────────────────────────────────
// THEME
// ─────────────────────────────────────────────
class AppTheme {
  static ThemeData dark() => ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0A0E1A),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF00E5FF),
          secondary: Color(0xFF7C4DFF),
          surface: Color(0xFF121828),
          error: Color(0xFFFF5252),
        ),
        fontFamily: 'Roboto',
      );

  static ThemeData light() => ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF0F4FF),
        colorScheme: const ColorScheme.light(
          primary: Color(0xFF0077B6),
          secondary: Color(0xFF6A0DAD),
          surface: Color(0xFFFFFFFF),
          error: Color(0xFFE53935),
        ),
        fontFamily: 'Roboto',
      );
}

// ─────────────────────────────────────────────
// MOCK DATA
// ─────────────────────────────────────────────
class MockData {
  // Districts → pharmacy count
  static final Map<String, int> pharmaciesByDistrict = {
    'Mysuru': 342,
    'Bengaluru Urban': 1287,
    'Tumkur': 198,
    'Hassan': 154,
    'Mandya': 176,
    'Kodagu': 89,
    'Chamarajanagar': 103,
    'Shivamogga': 221,
  };

  // Area → doctor count
  static final Map<String, int> doctorsByLocality = {
    'Vijayanagar': 87,
    'Jayalakshmipuram': 64,
    'Kuvempunagar': 53,
    'Saraswathipuram': 71,
    'Hebbal': 48,
    'Yadavagiri': 39,
    'Gokulam': 55,
    'Udayagiri': 33,
  };

  // Health conditions → patient count
  static final Map<String, int> patientsByCondition = {
    'Diabetes (Sugar)': 4820,
    'Hypertension (BP High)': 3640,
    'Paralysis': 980,
    'Cardiac Disease': 2100,
    'Asthma': 1760,
    'Arthritis': 2340,
    'Thyroid': 1490,
    'Obesity': 3200,
    'CKD': 870,
    'Cancer': 540,
  };

  // Prescription data per month
  static final List<Map<String, dynamic>> prescriptions = [
    {
      'id': 'RX-2024-001',
      'doctor': 'Dr. Ananya Rao',
      'date': '2024-01-15',
      'type': 'Chronic',
      'medicine': 'Metformin 500mg',
      'patients_used': 312,
      'area': 'Vijayanagar',
    },
    {
      'id': 'RX-2024-002',
      'doctor': 'Dr. Suresh Babu',
      'date': '2024-01-20',
      'type': 'Acute',
      'medicine': 'Amoxicillin 250mg',
      'patients_used': 198,
      'area': 'Kuvempunagar',
    },
    {
      'id': 'RX-2024-003',
      'doctor': 'Dr. Priya Nair',
      'date': '2024-02-05',
      'type': 'Preventive',
      'medicine': 'Atorvastatin 10mg',
      'patients_used': 421,
      'area': 'Jayalakshmipuram',
    },
    {
      'id': 'RX-2024-004',
      'doctor': 'Dr. Ramesh K',
      'date': '2024-02-18',
      'type': 'Chronic',
      'medicine': 'Amlodipine 5mg',
      'patients_used': 389,
      'area': 'Saraswathipuram',
    },
    {
      'id': 'RX-2024-005',
      'doctor': 'Dr. Kavitha Shetty',
      'date': '2024-03-01',
      'type': 'Acute',
      'medicine': 'Paracetamol 500mg',
      'patients_used': 876,
      'area': 'Gokulam',
    },
    {
      'id': 'RX-2024-006',
      'doctor': 'Dr. Manjunath S',
      'date': '2024-03-14',
      'type': 'Chronic',
      'medicine': 'Insulin Glargine',
      'patients_used': 234,
      'area': 'Hebbal',
    },
  ];

  // Medicine supply/demand by area
  static final List<Map<String, dynamic>> medicineAreaData = [
    {
      'medicine': 'Metformin',
      'area': 'Vijayanagar',
      'supply': 1200,
      'demand': 980,
    },
    {
      'medicine': 'Metformin',
      'area': 'Kuvempunagar',
      'supply': 800,
      'demand': 950,
    },
    {
      'medicine': 'Amlodipine',
      'area': 'Saraswathipuram',
      'supply': 600,
      'demand': 580,
    },
    {'medicine': 'Amoxicillin', 'area': 'Gokulam', 'supply': 1400, 'demand': 1320},
    {
      'medicine': 'Atorvastatin',
      'area': 'Jayalakshmipuram',
      'supply': 700,
      'demand': 710,
    },
    {
      'medicine': 'Paracetamol',
      'area': 'Hebbal',
      'supply': 2000,
      'demand': 1950,
    },
  ];

  // Stock data
  static final List<Map<String, dynamic>> stockData = [
    {
      'medicine': 'Metformin 500mg',
      'stock': 4500,
      'required': 3800,
      'status': 'Adequate',
    },
    {
      'medicine': 'Amlodipine 5mg',
      'stock': 1200,
      'required': 1800,
      'status': 'Low',
    },
    {
      'medicine': 'Amoxicillin 250mg',
      'stock': 3200,
      'required': 2900,
      'status': 'Adequate',
    },
    {
      'medicine': 'Atorvastatin 10mg',
      'stock': 400,
      'required': 1500,
      'status': 'Critical',
    },
    {
      'medicine': 'Insulin Glargine',
      'stock': 800,
      'required': 750,
      'status': 'Adequate',
    },
    {
      'medicine': 'Paracetamol 500mg',
      'stock': 8000,
      'required': 7200,
      'status': 'Adequate',
    },
    {
      'medicine': 'Omeprazole 20mg',
      'stock': 300,
      'required': 1100,
      'status': 'Critical',
    },
    {
      'medicine': 'Cetirizine 10mg',
      'stock': 2100,
      'required': 1900,
      'status': 'Adequate',
    },
  ];

  // Live user tracker (simulated)
  static const int totalAppUsers = 18420;
  static const int activeToday = 3247;
  static const int consultationsToday = 1082;
  static const double avgConsultationFee = 299.0;
  static const int consultationsThisMonth = 24680;

  // Monthly active users trend
  static final List<int> monthlyUsers = [
    8200,
    9400,
    10800,
    11500,
    13200,
    14900,
    16100,
    17300,
    18420,
  ];

  static final List<String> months = [
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
    'Jan',
    'Feb',
    'Mar',
    'Apr',
  ];
}

// ─────────────────────────────────────────────
// DASHBOARD ROOT + NAVIGATION
// ─────────────────────────────────────────────
class DashboardRoot extends StatefulWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;

  const DashboardRoot(
      {super.key, required this.isDark, required this.onToggleTheme});

  @override
  State<DashboardRoot> createState() => _DashboardRootState();
}

class _DashboardRootState extends State<DashboardRoot> {
  int _selectedIndex = 0;

  final List<_NavItem> _navItems = const [
    _NavItem(Icons.dashboard_rounded, 'Overview'),
    _NavItem(Icons.local_pharmacy_rounded, 'Pharmacies'),
    _NavItem(Icons.medical_services_rounded, 'Doctors'),
    _NavItem(Icons.favorite_rounded, 'Patients'),
    _NavItem(Icons.description_rounded, 'Prescriptions'),
    _NavItem(Icons.inventory_2_rounded, 'Stock'),
    _NavItem(Icons.track_changes_rounded, 'User Tracker'),
  ];

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = widget.isDark;

    final sidebarBg =
        isDark ? const Color(0xFF0D1220) : const Color(0xFFFFFFFF);
    final sidebarBorder =
        isDark ? const Color(0xFF1E2A45) : const Color(0xFFE0E8FF);

    return Scaffold(
      body: Row(
        children: [
          // ── Sidebar ──
          Container(
            width: 220,
            color: sidebarBg,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 32),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [cs.primary, cs.secondary],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(Icons.medical_information_rounded,
                            color: Colors.white, size: 20),
                      ),
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('CURO',
                              style: TextStyle(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 18,
                                  color: cs.primary,
                                  letterSpacing: 2)),
                          Text('Analytics',
                              style: TextStyle(
                                  fontSize: 10,
                                  color: cs.onSurface.withOpacity(0.5),
                                  letterSpacing: 1)),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 36),
                Expanded(
                  child: ListView.builder(
                    itemCount: _navItems.length,
                    itemBuilder: (context, i) {
                      final selected = i == _selectedIndex;
                      return _SidebarTile(
                        item: _navItems[i],
                        selected: selected,
                        isDark: isDark,
                        onTap: () => setState(() => _selectedIndex = i),
                      );
                    },
                  ),
                ),
                // Theme toggle
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
                  child: GestureDetector(
                    onTap: widget.onToggleTheme,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 10),
                      decoration: BoxDecoration(
                        color: sidebarBorder,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: sidebarBorder),
                      ),
                      child: Row(
                        children: [
                          Icon(
                              isDark
                                  ? Icons.light_mode_rounded
                                  : Icons.dark_mode_rounded,
                              size: 18,
                              color: cs.primary),
                          const SizedBox(width: 8),
                          Text(isDark ? 'Light Mode' : 'Dark Mode',
                              style: TextStyle(
                                  fontSize: 12,
                                  color: cs.onSurface.withOpacity(0.7))),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // ── Main Content ──
          Expanded(
            child: _buildPage(_selectedIndex),
          ),
        ],
      ),
    );
  }

  Widget _buildPage(int index) {
    switch (index) {
      case 0:
        return const OverviewPage();
      case 1:
        return const PharmaciesPage();
      case 2:
        return const DoctorsPage();
      case 3:
        return const PatientsPage();
      case 4:
        return const PrescriptionsPage();
      case 5:
        return const StockPage();
      case 6:
        return const UserTrackerPage();
      default:
        return const OverviewPage();
    }
  }
}

class _NavItem {
  final IconData icon;
  final String label;
  const _NavItem(this.icon, this.label);
}

class _SidebarTile extends StatelessWidget {
  final _NavItem item;
  final bool selected;
  final bool isDark;
  final VoidCallback onTap;

  const _SidebarTile({
    required this.item,
    required this.selected,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
        decoration: BoxDecoration(
          color: selected ? cs.primary.withOpacity(0.15) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
              color:
                  selected ? cs.primary.withOpacity(0.4) : Colors.transparent),
        ),
        child: Row(
          children: [
            Icon(item.icon,
                size: 18,
                color: selected ? cs.primary : cs.onSurface.withOpacity(0.5)),
            const SizedBox(width: 12),
            Text(item.label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight:
                      selected ? FontWeight.w600 : FontWeight.w400,
                  color: selected
                      ? cs.primary
                      : cs.onSurface.withOpacity(0.6),
                )),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// SHARED WIDGETS
// ─────────────────────────────────────────────
class PageWrapper extends StatelessWidget {
  final String title;
  final String subtitle;
  final List<Widget> children;

  const PageWrapper({
    super.key,
    required this.title,
    required this.subtitle,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.fromLTRB(28, 28, 28, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      color: cs.onSurface,
                      letterSpacing: -0.5)),
              const SizedBox(height: 4),
              Text(subtitle,
                  style: TextStyle(
                      fontSize: 13, color: cs.onSurface.withOpacity(0.5))),
            ],
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(28, 0, 28, 28),
            children: children,
          ),
        ),
      ],
    );
  }
}

class AnalyticsCard extends StatelessWidget {
  final String title;
  final Widget child;
  final EdgeInsets? padding;

  const AnalyticsCard({
    super.key,
    required this.title,
    required this.child,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: cs.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
            color: isDark
                ? const Color(0xFF1E2A45)
                : const Color(0xFFDDE5FF),
            width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.3 : 0.06),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
            child: Text(title,
                style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                    color: cs.onSurface)),
          ),
          Padding(
            padding: padding ?? const EdgeInsets.all(20),
            child: child,
          ),
        ],
      ),
    );
  }
}

class KpiCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;
  final String? sub;

  const KpiCard({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
    this.sub,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: cs.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
            color: isDark
                ? const Color(0xFF1E2A45)
                : const Color(0xFFDDE5FF)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.25 : 0.05),
            blurRadius: 16,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(height: 14),
          Text(value,
              style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  color: cs.onSurface)),
          const SizedBox(height: 4),
          Text(label,
              style: TextStyle(
                  fontSize: 12, color: cs.onSurface.withOpacity(0.5))),
          if (sub != null) ...[
            const SizedBox(height: 6),
            Text(sub!,
                style: TextStyle(
                    fontSize: 11,
                    color: color,
                    fontWeight: FontWeight.w600)),
          ],
        ],
      ),
    );
  }

}

// ─────────────────────────────────────────────
// SIMPLE BAR CHART PAINTER
// ─────────────────────────────────────────────
class SimpleBarChart extends StatelessWidget {
  final Map<String, int> data;
  final Color barColor;
  final double height;

  const SimpleBarChart({
    super.key,
    required this.data,
    required this.barColor,
    this.height = 180,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final maxVal = data.values.reduce(math.max).toDouble();

    return SizedBox(
      height: height,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: data.entries.map((entry) {
          final ratio = entry.value / maxVal;
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text('${entry.value}',
                      style: TextStyle(
                          fontSize: 9,
                          color: cs.onSurface.withOpacity(0.6),
                          fontWeight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 600),
                    height: (height - 40) * ratio,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [barColor, barColor.withOpacity(0.5)],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                      borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(6)),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    entry.key.length > 8
                        ? '${entry.key.substring(0, 7)}..'
                        : entry.key,
                    style: TextStyle(
                        fontSize: 8,
                        color: cs.onSurface.withOpacity(0.5)),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

// Simple horizontal bar
class HorizontalBar extends StatelessWidget {
  final String label;
  final int value;
  final int maxValue;
  final Color color;
  final String? suffix;

  const HorizontalBar({
    super.key,
    required this.label,
    required this.value,
    required this.maxValue,
    required this.color,
    this.suffix,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final ratio = value / maxValue;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label,
                  style: TextStyle(
                      fontSize: 12,
                      color: cs.onSurface.withOpacity(0.75),
                      fontWeight: FontWeight.w500)),
              Text('$value${suffix ?? ''}',
                  style: TextStyle(
                      fontSize: 12,
                      color: color,
                      fontWeight: FontWeight.w700)),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: ratio,
              minHeight: 8,
              backgroundColor: color.withOpacity(0.12),
              valueColor: AlwaysStoppedAnimation(color),
            ),
          ),
        ],
      ),
    );
  }
}

// Mini line sparkline painter
class SparklinePainter extends CustomPainter {
  final List<int> data;
  final Color color;

  SparklinePainter({required this.data, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    if (data.isEmpty) return;
    final maxVal = data.reduce(math.max).toDouble();
    final minVal = data.reduce(math.min).toDouble();
    final range = maxVal - minVal == 0 ? 1.0 : maxVal - minVal;

    final paint = Paint()
      ..color = color
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final fillPaint = Paint()
      ..shader = LinearGradient(
        colors: [color.withOpacity(0.3), color.withOpacity(0.0)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;

    final path = Path();
    final fillPath = Path();

    for (int i = 0; i < data.length; i++) {
      final x = i / (data.length - 1) * size.width;
      final y =
          size.height - ((data[i] - minVal) / range) * size.height * 0.85 - 4;
      if (i == 0) {
        path.moveTo(x, y);
        fillPath.moveTo(x, size.height);
        fillPath.lineTo(x, y);
      } else {
        path.lineTo(x, y);
        fillPath.lineTo(x, y);
      }
    }

    fillPath.lineTo(size.width, size.height);
    fillPath.close();

    canvas.drawPath(fillPath, fillPaint);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

// ─────────────────────────────────────────────
// PAGE 1: OVERVIEW
// ─────────────────────────────────────────────
class OverviewPage extends StatelessWidget {
  const OverviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final totalTransactions = MockData.consultationsThisMonth *
        MockData.avgConsultationFee;

    return PageWrapper(
      title: 'Analytics Overview',
      subtitle: 'Curo Health Platform — April 2024',
      children: [
        // KPI Row 1
        GridView.count(
          crossAxisCount: 4,
          crossAxisSpacing: 14,
          mainAxisSpacing: 14,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          childAspectRatio: 1.2,
          children: [
            KpiCard(
              label: 'Total App Users',
              value: '18,420',
              icon: Icons.people_rounded,
              color: cs.primary,
              sub: '↑ 12.4% this month',
            ),
            KpiCard(
              label: 'Active Today',
              value: '3,247',
              icon: Icons.online_prediction_rounded,
              color: const Color(0xFF00E676),
              sub: '17.6% of total users',
            ),
            KpiCard(
              label: 'Consultations Today',
              value: '1,082',
              icon: Icons.medical_services_rounded,
              color: const Color(0xFFFFB300),
              sub: '₹${(1082 * 299).toStringAsFixed(0)} est. revenue',
            ),
            KpiCard(
              label: 'Monthly Revenue (Est.)',
              value:
                  '₹${(totalTransactions / 100000).toStringAsFixed(1)}L',
              icon: Icons.currency_rupee_rounded,
              color: const Color(0xFFE040FB),
              sub: '${MockData.consultationsThisMonth} consultations',
            ),
          ],
        ),
        const SizedBox(height: 4),
        // KPI Row 2
        GridView.count(
          crossAxisCount: 4,
          crossAxisSpacing: 14,
          mainAxisSpacing: 14,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          childAspectRatio: 1.2,
          children: [
            KpiCard(
              label: 'Registered Doctors',
              value: '450',
              icon: Icons.local_hospital_rounded,
              color: const Color(0xFF29B6F6),
              sub: '8 localities covered',
            ),
            KpiCard(
              label: 'Partner Pharmacies',
              value: '2,570',
              icon: Icons.local_pharmacy_rounded,
              color: const Color(0xFFFF7043),
              sub: '8 districts mapped',
            ),
            KpiCard(
              label: 'Patient Records',
              value: '21,740',
              icon: Icons.favorite_rounded,
              color: const Color(0xFFEF5350),
              sub: '10 health conditions',
            ),
            KpiCard(
              label: 'Prescriptions Issued',
              value: '6,410',
              icon: Icons.description_rounded,
              color: const Color(0xFF66BB6A),
              sub: 'This month',
            ),
          ],
        ),
        const SizedBox(height: 4),
        // User growth sparkline
        AnalyticsCard(
          title: 'User Growth Trend (Last 9 Months)',
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: MockData.months
                    .map((m) => Text(m,
                        style: TextStyle(
                            fontSize: 10,
                            color:
                                cs.onSurface.withOpacity(0.45))))
                    .toList(),
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 120,
                child: CustomPaint(
                  size: const Size(double.infinity, 120),
                  painter: SparklinePainter(
                    data: MockData.monthlyUsers,
                    color: cs.primary,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: MockData.monthlyUsers
                    .map((v) => Text(
                          v >= 1000
                              ? '${(v / 1000).toStringAsFixed(1)}k'
                              : '$v',
                          style: TextStyle(
                              fontSize: 9,
                              color: cs.onSurface.withOpacity(0.4),
                              fontWeight: FontWeight.w600),
                        ))
                    .toList(),
              ),
            ],
          ),
        ),
        // Quick summary split
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: AnalyticsCard(
                title: 'Top Health Conditions',
                child: Column(
                  children: MockData.patientsByCondition.entries
                      .take(5)
                      .map((e) => HorizontalBar(
                            label: e.key,
                            value: e.value,
                            maxValue: 5000,
                            color: cs.primary,
                            suffix: ' pts',
                          ))
                      .toList(),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: AnalyticsCard(
                title: 'Critical Stock Alerts',
                child: Column(
                  children: MockData.stockData
                      .where((s) => s['status'] != 'Adequate')
                      .map((s) {
                    final isCritical = s['status'] == 'Critical';
                    final color = isCritical
                        ? const Color(0xFFEF5350)
                        : const Color(0xFFFFB300);
                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: color.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(10),
                        border:
                            Border.all(color: color.withOpacity(0.25)),
                      ),
                      child: Row(
                        children: [
                          Icon(
                              isCritical
                                  ? Icons.warning_rounded
                                  : Icons.info_rounded,
                              color: color,
                              size: 16),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(s['medicine'],
                                style: TextStyle(
                                    fontSize: 12,
                                    color: cs.onSurface
                                        .withOpacity(0.85))),
                          ),
                          Text(s['status'],
                              style: TextStyle(
                                  fontSize: 11,
                                  color: color,
                                  fontWeight: FontWeight.w700)),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// PAGE 2: PHARMACIES
// ─────────────────────────────────────────────
class PharmaciesPage extends StatelessWidget {
  const PharmaciesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return PageWrapper(
      title: 'Pharmacy Network',
      subtitle: 'District-wise pharmacy distribution across Karnataka',
      children: [
        // District cards grid
        GridView.count(
          crossAxisCount: 4,
          crossAxisSpacing: 14,
          mainAxisSpacing: 14,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          childAspectRatio: 1.35,
          children: MockData.pharmaciesByDistrict.entries.map((entry) {
            final colors = [
              cs.primary,
              cs.secondary,
              const Color(0xFF00E676),
              const Color(0xFFFFB300),
              const Color(0xFFFF7043),
              const Color(0xFF29B6F6),
              const Color(0xFFE040FB),
              const Color(0xFF66BB6A),
            ];
            final idx = MockData.pharmaciesByDistrict.keys
                .toList()
                .indexOf(entry.key);
            final c = colors[idx % colors.length];

            return Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: cs.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                    color: isDark
                        ? const Color(0xFF1E2A45)
                        : const Color(0xFFDDE5FF)),
                boxShadow: [
                  BoxShadow(
                    color: c.withOpacity(0.08),
                    blurRadius: 20,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: c.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child:
                        Icon(Icons.local_pharmacy_rounded, color: c, size: 20),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${entry.value}',
                          style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w800,
                              color: c)),
                      Text('Pharmacies',
                          style: TextStyle(
                              fontSize: 10,
                              color: cs.onSurface.withOpacity(0.45))),
                      const SizedBox(height: 4),
                      Text(entry.key,
                          style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: cs.onSurface.withOpacity(0.8))),
                    ],
                  ),
                ],
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 4),
        // Bar chart
        AnalyticsCard(
          title: 'District-wise Pharmacy Count',
          child: SimpleBarChart(
            data: MockData.pharmaciesByDistrict,
            barColor: cs.primary,
            height: 200,
          ),
        ),
        // Table
        AnalyticsCard(
          title: 'Pharmacy Distribution Table',
          padding: EdgeInsets.zero,
          child: _PharmacyTable(),
        ),
      ],
    );
  }
}

class _PharmacyTable extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final total =
        MockData.pharmaciesByDistrict.values.reduce((a, b) => a + b);

    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Table(
        columnWidths: const {
          0: FlexColumnWidth(3),
          1: FlexColumnWidth(2),
          2: FlexColumnWidth(2),
          3: FlexColumnWidth(3),
        },
        children: [
          TableRow(
            decoration: BoxDecoration(
              color: isDark
                  ? const Color(0xFF1A2340)
                  : const Color(0xFFEEF2FF),
            ),
            children: ['District', 'Pharmacies', 'Share %', 'Coverage']
                .map((h) => Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                      child: Text(h,
                          style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: cs.onSurface.withOpacity(0.6),
                              letterSpacing: 0.5)),
                    ))
                .toList(),
          ),
          ...MockData.pharmaciesByDistrict.entries.map((entry) {
            final pct = (entry.value / total * 100).toStringAsFixed(1);
            final coverage = entry.value > 300
                ? 'High'
                : entry.value > 150
                    ? 'Medium'
                    : 'Low';
            final covColor = coverage == 'High'
                ? const Color(0xFF66BB6A)
                : coverage == 'Medium'
                    ? const Color(0xFFFFB300)
                    : const Color(0xFFEF5350);
            return TableRow(
              decoration: BoxDecoration(
                border: Border(
                    bottom: BorderSide(
                        color: isDark
                            ? const Color(0xFF1E2A45)
                            : const Color(0xFFEEF2FF))),
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 12),
                  child: Text(entry.key,
                      style: TextStyle(
                          fontSize: 12,
                          color: cs.onSurface.withOpacity(0.8))),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 12),
                  child: Text('${entry.value}',
                      style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: cs.primary)),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 12),
                  child: Text('$pct%',
                      style: TextStyle(
                          fontSize: 12,
                          color: cs.onSurface.withOpacity(0.6))),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: covColor.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(coverage,
                        style: TextStyle(
                            fontSize: 11,
                            color: covColor,
                            fontWeight: FontWeight.w700)),
                  ),
                ),
              ],
            );
          }),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// PAGE 3: DOCTORS
// ─────────────────────────────────────────────
class DoctorsPage extends StatelessWidget {
  const DoctorsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final maxDoc = MockData.doctorsByLocality.values.reduce(math.max);

    return PageWrapper(
      title: 'Doctor Network',
      subtitle: 'Locality-wise doctor distribution in Mysuru',
      children: [
        // Locality cards
        GridView.count(
          crossAxisCount: 4,
          crossAxisSpacing: 14,
          mainAxisSpacing: 14,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          childAspectRatio: 1.5,
          children: MockData.doctorsByLocality.entries.map((entry) {
            final colors = [
              cs.primary,
              const Color(0xFF00E676),
              const Color(0xFFFFB300),
              cs.secondary,
              const Color(0xFF29B6F6),
              const Color(0xFFFF7043),
              const Color(0xFFE040FB),
              const Color(0xFF66BB6A),
            ];
            final idx =
                MockData.doctorsByLocality.keys.toList().indexOf(entry.key);
            final c = colors[idx % colors.length];
            final ratio = entry.value / maxDoc;

            return Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: cs.surface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                    color: isDark
                        ? const Color(0xFF1E2A45)
                        : const Color(0xFFDDE5FF)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.person_rounded, color: c, size: 16),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(entry.key,
                            style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: cs.onSurface.withOpacity(0.75)),
                            overflow: TextOverflow.ellipsis),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${entry.value}',
                          style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w800,
                              color: c)),
                      const SizedBox(height: 6),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(3),
                        child: LinearProgressIndicator(
                          value: ratio,
                          minHeight: 4,
                          backgroundColor: c.withOpacity(0.12),
                          valueColor: AlwaysStoppedAnimation(c),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 4),
        AnalyticsCard(
          title: 'Doctors per Locality (Bar Chart)',
          child: SimpleBarChart(
            data: MockData.doctorsByLocality,
            barColor: cs.secondary,
            height: 200,
          ),
        ),
        AnalyticsCard(
          title: 'Locality Coverage Analysis',
          child: Column(
            children: MockData.doctorsByLocality.entries.map((entry) {
              return HorizontalBar(
                label: entry.key,
                value: entry.value,
                maxValue: maxDoc,
                color: cs.secondary,
                suffix: ' doctors',
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// PAGE 4: PATIENTS
// ─────────────────────────────────────────────
class PatientsPage extends StatelessWidget {
  const PatientsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final condColors = [
      const Color(0xFFEF5350),
      const Color(0xFFFFB300),
      const Color(0xFF9C27B0),
      const Color(0xFFE53935),
      const Color(0xFF29B6F6),
      const Color(0xFFFF7043),
      const Color(0xFF26A69A),
      const Color(0xFFE040FB),
      const Color(0xFF8D6E63),
      const Color(0xFF66BB6A),
    ];

    final total = MockData.patientsByCondition.values.reduce((a, b) => a + b);
    final maxPat = MockData.patientsByCondition.values.reduce(math.max);

    return PageWrapper(
      title: 'Patient Analytics',
      subtitle: 'Health condition categorization across registered patients',
      children: [
        // Condition Cards
        GridView.count(
          crossAxisCount: 5,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          childAspectRatio: 1.1,
          children: MockData.patientsByCondition.entries
              .toList()
              .asMap()
              .entries
              .map((mapEntry) {
            final idx = mapEntry.key;
            final entry = mapEntry.value;
            final c = condColors[idx % condColors.length];
            final pct = (entry.value / total * 100).toStringAsFixed(1);

            return Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: cs.surface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                    color: isDark
                        ? const Color(0xFF1E2A45)
                        : const Color(0xFFDDE5FF)),
                boxShadow: [
                  BoxShadow(
                    color: c.withOpacity(0.06),
                    blurRadius: 12,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: c.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child:
                        Icon(Icons.favorite_rounded, color: c, size: 14),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${entry.value}',
                          style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              color: c)),
                      Text('$pct%',
                          style: TextStyle(
                              fontSize: 10,
                              color: cs.onSurface.withOpacity(0.4))),
                      const SizedBox(height: 4),
                      Text(entry.key,
                          style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: cs.onSurface.withOpacity(0.7)),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ],
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 4),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: AnalyticsCard(
                title: 'Condition Distribution (Bar)',
                child: SimpleBarChart(
                  data: MockData.patientsByCondition,
                  barColor: const Color(0xFFEF5350),
                  height: 220,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: AnalyticsCard(
                title: 'Patient Load by Condition',
                child: Column(
                  children: MockData.patientsByCondition.entries
                      .toList()
                      .asMap()
                      .entries
                      .map((me) {
                    return HorizontalBar(
                      label: me.value.key,
                      value: me.value.value,
                      maxValue: maxPat,
                      color: condColors[me.key % condColors.length],
                      suffix: ' pts',
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        ),
        AnalyticsCard(
          title: 'Summary Statistics',
          child: Row(
            children: [
              _StatTile('Total Patients', '$total', cs.primary),
              _StatTile('Avg per Condition',
                  '${(total / MockData.patientsByCondition.length).toStringAsFixed(0)}',
                  const Color(0xFFFFB300)),
              _StatTile('Highest Condition',
                  'Diabetes\n(4,820 pts)', const Color(0xFFEF5350)),
              _StatTile('Conditions Tracked',
                  '${MockData.patientsByCondition.length}',
                  const Color(0xFF66BB6A)),
            ]
                .map((w) => Expanded(child: w))
                .toList(),
          ),
        ),
      ],
    );
  }
}

class _StatTile extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _StatTile(this.label, this.value, this.color);

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 6),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(value,
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: color)),
          const SizedBox(height: 4),
          Text(label,
              style: TextStyle(
                  fontSize: 11, color: cs.onSurface.withOpacity(0.55))),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// PAGE 5: PRESCRIPTIONS
// ─────────────────────────────────────────────
class PrescriptionsPage extends StatefulWidget {
  const PrescriptionsPage({super.key});

  @override
  State<PrescriptionsPage> createState() => _PrescriptionsPageState();
}

class _PrescriptionsPageState extends State<PrescriptionsPage> {
  String _filterType = 'All';
  String _filterMonth = 'All';
  final _types = ['All', 'Chronic', 'Acute', 'Preventive'];
  final _monthOptions = ['All', 'January', 'February', 'March'];

  List<Map<String, dynamic>> get _filtered {
    return MockData.prescriptions.where((rx) {
      final typeMatch = _filterType == 'All' || rx['type'] == _filterType;
      final monthMap = {
        'January': '2024-01',
        'February': '2024-02',
        'March': '2024-03',
      };
      final monthMatch = _filterMonth == 'All' ||
          (rx['date'] as String).startsWith(monthMap[_filterMonth] ?? '');
      return typeMatch && monthMatch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Medicine area supply/demand map
    final Map<String, int> demandByArea = {};
    for (var d in MockData.medicineAreaData) {
      demandByArea[d['area']] =
          (demandByArea[d['area']] ?? 0) + (d['demand'] as int);
    }

    return PageWrapper(
      title: 'Prescription Analytics',
      subtitle: 'Doctor prescriptions, usage stats, and area-wise medicine demand',
      children: [
        // Filters
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: cs.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
                color: isDark
                    ? const Color(0xFF1E2A45)
                    : const Color(0xFFDDE5FF)),
          ),
          child: Row(
            children: [
              Text('Filter: ',
                  style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: cs.onSurface.withOpacity(0.6),
                      fontSize: 13)),
              const SizedBox(width: 12),
              // Type filter
              ..._types.map((t) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: GestureDetector(
                      onTap: () => setState(() => _filterType = t),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 7),
                        decoration: BoxDecoration(
                          color: _filterType == t
                              ? cs.primary
                              : cs.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(t,
                            style: TextStyle(
                                fontSize: 12,
                                color: _filterType == t
                                    ? Colors.white
                                    : cs.primary,
                                fontWeight: FontWeight.w600)),
                      ),
                    ),
                  )),
              const SizedBox(width: 16),
              const VerticalDivider(width: 1),
              const SizedBox(width: 16),
              // Month filter
              ..._monthOptions.map((m) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: GestureDetector(
                      onTap: () => setState(() => _filterMonth = m),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 7),
                        decoration: BoxDecoration(
                          color: _filterMonth == m
                              ? cs.secondary
                              : cs.secondary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(m,
                            style: TextStyle(
                                fontSize: 12,
                                color: _filterMonth == m
                                    ? Colors.white
                                    : cs.secondary,
                                fontWeight: FontWeight.w600)),
                      ),
                    ),
                  )),
              const Spacer(),
              Text('${_filtered.length} records',
                  style: TextStyle(
                      fontSize: 12, color: cs.onSurface.withOpacity(0.4))),
            ],
          ),
        ),
        const SizedBox(height: 16),
        // Prescription table
        AnalyticsCard(
          title: 'Prescription Records',
          padding: EdgeInsets.zero,
          child: _PrescriptionTable(prescriptions: _filtered),
        ),
        // Medicine supply/demand
        AnalyticsCard(
          title: 'Medicine Supply vs Demand by Area',
          child: Column(
            children: MockData.medicineAreaData.map((d) {
              final supply = d['supply'] as int;
              final demand = d['demand'] as int;
              final deficit = demand > supply;
              final color = deficit
                  ? const Color(0xFFEF5350)
                  : const Color(0xFF66BB6A);

              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.06),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: color.withOpacity(0.2)),
                ),
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(d['medicine'],
                              style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 13,
                                  color: cs.onSurface.withOpacity(0.85))),
                          Text(d['area'],
                              style: TextStyle(
                                  fontSize: 11,
                                  color: cs.onSurface.withOpacity(0.45))),
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 3,
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Supply: $supply',
                                  style: TextStyle(
                                      fontSize: 11,
                                      color:
                                          cs.onSurface.withOpacity(0.6))),
                              Text('Demand: $demand',
                                  style: TextStyle(
                                      fontSize: 11,
                                      color:
                                          cs.onSurface.withOpacity(0.6))),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(4),
                                child: LinearProgressIndicator(
                                  value: supply / (supply + demand),
                                  minHeight: 8,
                                  backgroundColor:
                                      const Color(0xFFEF5350).withOpacity(0.3),
                                  valueColor:
                                      const AlwaysStoppedAnimation(Color(0xFF66BB6A)),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: color.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(deficit ? 'Deficit' : 'Surplus',
                          style: TextStyle(
                              fontSize: 11,
                              color: color,
                              fontWeight: FontWeight.w700)),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class _PrescriptionTable extends StatelessWidget {
  final List<Map<String, dynamic>> prescriptions;

  const _PrescriptionTable({required this.prescriptions});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final headers = [
      'Rx ID',
      'Doctor',
      'Date',
      'Type',
      'Medicine',
      'Patients Used',
      'Area'
    ];

    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          headingRowColor: WidgetStateProperty.all(
              isDark ? const Color(0xFF1A2340) : const Color(0xFFEEF2FF)),
          headingTextStyle: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: cs.onSurface.withOpacity(0.6),
              letterSpacing: 0.5),
          dataTextStyle: TextStyle(
              fontSize: 12, color: cs.onSurface.withOpacity(0.8)),
          dividerThickness: 0.5,
          columns: headers
              .map((h) => DataColumn(label: Text(h)))
              .toList(),
          rows: prescriptions.map((rx) {
            final typeColor = rx['type'] == 'Chronic'
                ? const Color(0xFFFFB300)
                : rx['type'] == 'Acute'
                    ? const Color(0xFFEF5350)
                    : const Color(0xFF66BB6A);
            return DataRow(cells: [
              DataCell(Text(rx['id'],
                  style: TextStyle(
                      color: cs.primary,
                      fontWeight: FontWeight.w700,
                      fontSize: 11))),
              DataCell(Text(rx['doctor'])),
              DataCell(Text(rx['date'])),
              DataCell(Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: typeColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(rx['type'],
                    style: TextStyle(
                        color: typeColor,
                        fontSize: 11,
                        fontWeight: FontWeight.w700)),
              )),
              DataCell(Text(rx['medicine'])),
              DataCell(Text('${rx['patients_used']}',
                  style: const TextStyle(fontWeight: FontWeight.w700))),
              DataCell(Text(rx['area'])),
            ]);
          }).toList(),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// PAGE 6: STOCK
// ─────────────────────────────────────────────
class StockPage extends StatelessWidget {
  const StockPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final adequate =
        MockData.stockData.where((s) => s['status'] == 'Adequate').length;
    final low = MockData.stockData.where((s) => s['status'] == 'Low').length;
    final critical =
        MockData.stockData.where((s) => s['status'] == 'Critical').length;

    return PageWrapper(
      title: 'Medicine Stock Tracker',
      subtitle: 'Real-time inventory levels based on demand requirements',
      children: [
        // Summary row
        Row(
          children: [
            Expanded(
              child: KpiCard(
                label: 'Adequate Stock',
                value: '$adequate',
                icon: Icons.check_circle_rounded,
                color: const Color(0xFF66BB6A),
                sub: 'medicines',
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: KpiCard(
                label: 'Low Stock',
                value: '$low',
                icon: Icons.warning_amber_rounded,
                color: const Color(0xFFFFB300),
                sub: 'needs reorder soon',
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: KpiCard(
                label: 'Critical',
                value: '$critical',
                icon: Icons.dangerous_rounded,
                color: const Color(0xFFEF5350),
                sub: 'urgent restock needed',
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: KpiCard(
                label: 'Total Medicines',
                value: '${MockData.stockData.length}',
                icon: Icons.inventory_2_rounded,
                color: cs.primary,
                sub: 'tracked items',
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        // Stock cards
        AnalyticsCard(
          title: 'Stock Level by Medicine (Based on Requirement Only)',
          child: Column(
            children: MockData.stockData.map((s) {
              final stock = s['stock'] as int;
              final required = s['required'] as int;
              final ratio = (stock / required).clamp(0.0, 1.0);
              final isOver = stock > required;
              final isCritical = s['status'] == 'Critical';
              final isLow = s['status'] == 'Low';

              final color = isCritical
                  ? const Color(0xFFEF5350)
                  : isLow
                      ? const Color(0xFFFFB300)
                      : const Color(0xFF66BB6A);

              return Container(
                margin: const EdgeInsets.only(bottom: 14),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: isDark
                      ? const Color(0xFF1A2340)
                      : const Color(0xFFF8FAFF),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                      color: isDark
                          ? const Color(0xFF1E2A45)
                          : const Color(0xFFE8EEFF)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(s['medicine'],
                              style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 13,
                                  color: cs.onSurface.withOpacity(0.85))),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: color.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(s['status'],
                              style: TextStyle(
                                  fontSize: 11,
                                  color: color,
                                  fontWeight: FontWeight.w700)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text('Stock: $stock units',
                                      style: TextStyle(
                                          fontSize: 11,
                                          color: cs.onSurface
                                              .withOpacity(0.55))),
                                  Text('Required: $required units',
                                      style: TextStyle(
                                          fontSize: 11,
                                          color: cs.onSurface
                                              .withOpacity(0.55))),
                                ],
                              ),
                              const SizedBox(height: 6),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(4),
                                child: LinearProgressIndicator(
                                  value: ratio,
                                  minHeight: 10,
                                  backgroundColor:
                                      color.withOpacity(0.12),
                                  valueColor:
                                      AlwaysStoppedAnimation(color),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          isOver
                              ? '+${stock - required}'
                              : '${stock - required}',
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: isOver
                                  ? const Color(0xFF66BB6A)
                                  : const Color(0xFFEF5350)),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// PAGE 7: USER TRACKER
// ─────────────────────────────────────────────
class UserTrackerPage extends StatelessWidget {
  const UserTrackerPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final _ = Theme.of(context).brightness == Brightness.dark;

    final dailyRevenue = MockData.consultationsToday * MockData.avgConsultationFee;
    final monthlyRevenue =
        MockData.consultationsThisMonth * MockData.avgConsultationFee;

    // Hourly active users (mock)
    final hourlyData = {
      '6AM': 120,
      '8AM': 450,
      '10AM': 920,
      '12PM': 780,
      '2PM': 640,
      '4PM': 870,
      '6PM': 1100,
      '8PM': 830,
      '10PM': 340,
    };

    return PageWrapper(
      title: 'User Activity Tracker',
      subtitle: 'Live app engagement, consultations & estimated transaction volume',
      children: [
        // KPI row
        GridView.count(
          crossAxisCount: 4,
          crossAxisSpacing: 14,
          mainAxisSpacing: 14,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          childAspectRatio: 1.15,
          children: [
            KpiCard(
              label: 'Total Registered Users',
              value: '18,420',
              icon: Icons.people_rounded,
              color: cs.primary,
              sub: 'All-time signups',
            ),
            KpiCard(
              label: 'Active Users Today',
              value: '3,247',
              icon: Icons.online_prediction_rounded,
              color: const Color(0xFF00E676),
              sub: '17.6% DAU rate',
            ),
            KpiCard(
              label: 'Consultations Today',
              value: '${MockData.consultationsToday}',
              icon: Icons.video_call_rounded,
              color: const Color(0xFFFFB300),
              sub: 'Avg fee ₹${MockData.avgConsultationFee.toInt()}',
            ),
            KpiCard(
              label: 'Est. Revenue Today',
              value: '₹${(dailyRevenue / 1000).toStringAsFixed(0)}K',
              icon: Icons.currency_rupee_rounded,
              color: const Color(0xFFE040FB),
              sub: 'Direct platform estimate',
            ),
          ],
        ),
        const SizedBox(height: 4),
        // Revenue estimation card
        AnalyticsCard(
          title: 'Transaction Volume Estimation',
          child: Row(
            children: [
              Expanded(
                child: _RevenueBox(
                  label: 'Daily Estimate',
                  consultations: MockData.consultationsToday,
                  fee: MockData.avgConsultationFee,
                  revenue: dailyRevenue,
                  color: const Color(0xFFFFB300),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: _RevenueBox(
                  label: 'Monthly Estimate',
                  consultations: MockData.consultationsThisMonth,
                  fee: MockData.avgConsultationFee,
                  revenue: monthlyRevenue,
                  color: const Color(0xFFE040FB),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: _RevenueBox(
                  label: 'Annual Projection',
                  consultations: MockData.consultationsThisMonth * 12,
                  fee: MockData.avgConsultationFee,
                  revenue: monthlyRevenue * 12,
                  color: cs.primary,
                ),
              ),
            ],
          ),
        ),
        // Hourly chart
        AnalyticsCard(
          title: 'Hourly Active Users (Today)',
          child: SimpleBarChart(
            data: hourlyData,
            barColor: cs.primary,
            height: 200,
          ),
        ),
        // Monthly growth
        AnalyticsCard(
          title: 'Monthly User Growth',
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: MockData.months
                    .map((m) => Text(m,
                        style: TextStyle(
                            fontSize: 10,
                            color: cs.onSurface.withOpacity(0.45))))
                    .toList(),
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 130,
                child: CustomPaint(
                  size: const Size(double.infinity, 130),
                  painter: SparklinePainter(
                    data: MockData.monthlyUsers,
                    color: const Color(0xFF00E676),
                  ),
                ),
              ),
            ],
          ),
        ),
        // Engagement metrics
        AnalyticsCard(
          title: 'Engagement Metrics',
          child: Row(
            children: [
              _MetricTile('DAU/MAU Ratio', '17.6%', cs.primary,
                  Icons.people_alt_rounded),
              _MetricTile('Avg Session', '14 min', const Color(0xFFFFB300),
                  Icons.timer_rounded),
              _MetricTile('Return Rate', '68.4%', const Color(0xFF66BB6A),
                  Icons.replay_rounded),
              _MetricTile('Avg Consultations\n/ User / Month', '1.34',
                  const Color(0xFFE040FB), Icons.medical_services_rounded),
              _MetricTile('Platform Revenue\nShare (Est.)', '15%',
                  const Color(0xFF29B6F6), Icons.pie_chart_rounded),
            ].map((w) => Expanded(child: w)).toList(),
          ),
        ),
      ],
    );
  }
}

class _RevenueBox extends StatelessWidget {
  final String label;
  final int consultations;
  final double fee;
  final double revenue;
  final Color color;

  const _RevenueBox({
    required this.label,
    required this.consultations,
    required this.fee,
    required this.revenue,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final revStr = revenue >= 100000
        ? '₹${(revenue / 100000).toStringAsFixed(2)}L'
        : '₹${(revenue / 1000).toStringAsFixed(1)}K';

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: color.withOpacity(0.07),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withOpacity(0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                  color: cs.onSurface.withOpacity(0.7))),
          const SizedBox(height: 12),
          Text(revStr,
              style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  color: color)),
          const SizedBox(height: 8),
          Text('$consultations consultations × ₹${fee.toInt()}',
              style: TextStyle(
                  fontSize: 11, color: cs.onSurface.withOpacity(0.45))),
        ],
      ),
    );
  }
}

class _MetricTile extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final IconData icon;

  const _MetricTile(this.label, this.value, this.color, this.icon);

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 6),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 18),
          const SizedBox(height: 10),
          Text(value,
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: color)),
          const SizedBox(height: 4),
          Text(label,
              style: TextStyle(
                  fontSize: 10,
                  color: cs.onSurface.withOpacity(0.5),
                  height: 1.4)),
        ],
      ),
    );
  }
}
//D:\hc medcare\hospmgmt\android