import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

const Color bgColor = Color(0xFF020817);
const Color cardColor = Color(0xFF06122B);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SOC Dashboard',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: bgColor,
      ),
      home: const SplashScreen(),
    );
  }
}

// ======================================================
// SPLASH SCREEN
// ======================================================

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(
      const Duration(seconds: 3),
      () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => const LoginScreen(),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 110,
              width: 110,
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.cyanAccent.withOpacity(.3),
                    blurRadius: 25,
                  )
                ],
              ),
              child: const Icon(
                Icons.shield_outlined,
                size: 55,
                color: Colors.cyanAccent,
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              "NEXUS SOC",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "Security Operations Center",
              style: TextStyle(
                color: Colors.grey.shade400,
              ),
            ),
            const SizedBox(height: 40),
            const CircularProgressIndicator(
              color: Colors.cyanAccent,
            ),
          ],
        ),
      ),
    );
  }
}

// ======================================================
// LOGIN SCREEN
// ======================================================

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
            ),
            child: Column(
              children: [
                Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.cyanAccent.withOpacity(.3),
                        blurRadius: 20,
                      )
                    ],
                  ),
                  child: const Icon(
                    Icons.shield_outlined,
                    color: Colors.cyanAccent,
                    size: 35,
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  "Welcome Back",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Authenticate to access SOC Dashboard",
                  style: TextStyle(
                    color: Colors.grey.shade400,
                  ),
                ),
                const SizedBox(height: 35),

                // EMAIL

                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "EMAIL ADDRESS",
                    style: TextStyle(
                      color: Colors.grey.shade500,
                      fontSize: 11,
                    ),
                  ),
                ),
                const SizedBox(height: 8),

                TextField(
                  decoration: InputDecoration(
                    hintText: "analyst@nexus.soc",
                    prefixIcon: const Icon(
                      Icons.email_outlined,
                    ),
                    filled: true,
                    fillColor: cardColor,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "PASSWORD",
                    style: TextStyle(
                      color: Colors.grey.shade500,
                      fontSize: 11,
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                TextField(
                  obscureText: true,
                  decoration: InputDecoration(
                    prefixIcon: const Icon(
                      Icons.lock_outline,
                    ),
                    filled: true,
                    fillColor: cardColor,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {},
                    child: const Text(
                      "Forgot password?",
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.cyanAccent,
                      foregroundColor: Colors.black,
                    ),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const DashboardScreen(),
                        ),
                      );
                    },
                    child: const Text(
                      "Secure Login",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                const Row(
                  children: [
                    Expanded(child: Divider()),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                      ),
                      child: Text(
                        "OR CONTINUE WITH",
                      ),
                    ),
                    Expanded(child: Divider()),
                  ],
                ),

                const SizedBox(height: 25),

                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: OutlinedButton.icon(
                    icon: const Icon(
                      Icons.fingerprint,
                      color: Colors.cyanAccent,
                    ),
                    label: const Text(
                      "Biometric Login",
                    ),
                    onPressed: () {},
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ======================================================
// DASHBOARD
// ======================================================

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.menu),
                    const SizedBox(width: 15),
                    const Text(
                      "Overview",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    CircleAvatar(
                      backgroundColor: Colors.blueGrey,
                      child: const Text("AC"),
                    ),
                  ],
                ),
                const SizedBox(height: 25),
                const Text(
                  "Good morning, Alex",
                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                RichText(
                  text: const TextSpan(
                    children: [
                      TextSpan(
                        text: "System status is ",
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 18,
                        ),
                      ),
                      TextSpan(
                        text: "Optimal",
                        style: TextStyle(
                          color: Colors.greenAccent,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 25),
                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  mainAxisSpacing: 15,
                  crossAxisSpacing: 15,
                  childAspectRatio: 1.2,
                  children: const [
                    StatCard(
                      icon: Icons.shield_outlined,
                      color: Colors.pinkAccent,
                      value: "1,284",
                      title: "TOTAL THREATS",
                    ),
                    StatCard(
                      icon: Icons.show_chart,
                      color: Colors.orange,
                      value: "3",
                      title: "ACTIVE INCIDENTS",
                    ),
                    StatCard(
                      icon: Icons.dns,
                      color: Colors.greenAccent,
                      value: "99.9%",
                      title: "SYSTEM HEALTH",
                    ),
                    StatCard(
                      icon: Icons.account_tree_outlined,
                      color: Colors.cyanAccent,
                      value: "Secured",
                      title: "NETWORK STATUS",
                    ),
                  ],
                ),
                const SizedBox(height: 25),
                Container(
                  height: 250,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "THREAT ACTIVITY (24H)",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Expanded(
                        child: CustomPaint(
                          painter: ThreatPainter(),
                          child: Container(),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 25),
                const Text(
                  "QUICK ACTIONS",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 15),
                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 3,
                  mainAxisSpacing: 15,
                  crossAxisSpacing: 15,
                  childAspectRatio: .9,
                  children: const [
                    ActionCard(
                        icon: Icons.account_tree,
                        title: "Network",
                        color: Colors.cyanAccent),
                    ActionCard(
                        icon: Icons.radar, title: "IDS", color: Colors.orange),
                    ActionCard(
                        icon: Icons.shield_outlined,
                        title: "Firewall",
                        color: Colors.deepPurpleAccent),
                    ActionCard(
                        icon: Icons.warning_amber,
                        title: "Alerts",
                        color: Colors.pinkAccent),
                    ActionCard(
                        icon: Icons.dns,
                        title: "Vuln Scan",
                        color: Colors.cyanAccent),
                    ActionCard(
                        icon: Icons.people,
                        title: "Users",
                        color: Colors.white),
                    ActionCard(
                        icon: Icons.notifications,
                        title: "Notifs",
                        color: Colors.amber),
                    ActionCard(
                        icon: Icons.menu_book,
                        title: "Training",
                        color: Colors.greenAccent),
                    ActionCard(
                        icon: Icons.settings,
                        title: "Settings",
                        color: Colors.blueGrey),
                  ],
                ),
                const SizedBox(height: 30),
                Row(
                  children: [
                    const Text(
                      "RECENT ALERTS",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: () {},
                      child: const Text("View All"),
                    )
                  ],
                ),
                const AlertTile(
                  title: "Multiple Failed Logins",
                  source: "Active Directory • 2m ago",
                  level: "HIGH",
                  color: Colors.orange,
                ),
                const SizedBox(height: 12),
                const AlertTile(
                  title: "Unusual Outbound Traffic",
                  source: "Firewall Edge • 15m ago",
                  level: "CRITICAL",
                  color: Colors.pinkAccent,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ======================================================
// WIDGETS
// ======================================================

class StatCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String value;
  final String title;

  const StatCard({
    super.key,
    required this.icon,
    required this.color,
    required this.value,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color),
          const SizedBox(height: 10),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class ActionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;

  const ActionCard({
    super.key,
    required this.icon,
    required this.title,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: color,
            size: 34,
          ),
          const SizedBox(height: 10),
          Text(title),
        ],
      ),
    );
  }
}

class AlertTile extends StatelessWidget {
  final String title;
  final String source;
  final String level;
  final Color color;

  const AlertTile({
    super.key,
    required this.title,
    required this.source,
    required this.level,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 5,
            backgroundColor: color,
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                Text(
                  source,
                  style: const TextStyle(
                    color: Colors.white60,
                  ),
                )
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 8,
            ),
            decoration: BoxDecoration(
              color: color.withOpacity(.2),
              borderRadius: BorderRadius..circular(8),
            ),
            child: Text(
              level,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ======================================================
// GRAPH
// ======================================================

class ThreatPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.pinkAccent
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke;

    final path = Path();

    path.moveTo(0, size.height - 20);
    path.lineTo(size.width * .20, size.height - 25);
    path.lineTo(size.width * .35, size.height - 80);
    path.lineTo(size.width * .55, size.height - 130);
    path.lineTo(size.width * .70, size.height - 150);
    path.lineTo(size.width * .85, size.height - 60);
    path.lineTo(size.width, size.height - 10);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
