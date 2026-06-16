import 'package:flutter/material.dart';

void main() {
  runApp(const VitalTrackApp());
}

const Color bg = Color(0xFF07120F);
const Color bg2 = Color(0xFF0B1020);
const Color card = Color(0xFF13241F);
const Color green = Color(0xFF35F2D0);

class VitalTrackApp extends StatelessWidget {
  const VitalTrackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'Roboto'),
      home: const SplashScreen(),
    );
  }
}

Widget fullButton(String text, VoidCallback onTap) {
  return SizedBox(
    width: double.infinity,
    height: 52,
    child: ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: green,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      onPressed: onTap,
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.black,
          fontSize: 15,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  );
}

void go(BuildContext context, Widget page) {
  Navigator.push(context, MaterialPageRoute(builder: (_) => page));
}

class AppCard extends StatelessWidget {
  final Widget child;
  const AppCard({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: green.withOpacity(0.15)),
      ),
      child: child,
    );
  }
}

/* SCREEN 1 */
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.favorite, color: green, size: 80),
              const SizedBox(height: 30),
              const Text(
                "VITAL\nTRACK",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: green,
                  fontSize: 56,
                  fontWeight: FontWeight.w900,
                  height: 0.9,
                ),
              ),
              const SizedBox(height: 15),
              const Text(
                "SMART HEALTH TRACKER",
                style: TextStyle(color: green, letterSpacing: 2),
              ),
              const SizedBox(height: 70),
              fullButton("Next →", () => go(context, const MedicineScreen())),
            ],
          ),
        ),
      ),
    );
  }
}

/* SCREEN 2 */
class MedicineScreen extends StatelessWidget {
  const MedicineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("VitalAI",
                  style: TextStyle(
                      color: green, fontSize: 28, fontWeight: FontWeight.bold)),
              const SizedBox(height: 35),
              Container(
                height: 210,
                width: double.infinity,
                decoration: BoxDecoration(
                    color: card, borderRadius: BorderRadius.circular(25)),
                child: const Icon(Icons.medication, color: green, size: 100),
              ),
              const SizedBox(height: 30),
              const Text(
                "Smart\nMedicine\nReminders",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 34,
                    fontWeight: FontWeight.w900),
              ),
              const SizedBox(height: 15),
              const Text(
                "Never miss a dose with AI-powered medicine reminders.",
                style: TextStyle(color: Colors.white60),
              ),
              const Spacer(),
              fullButton("Next →", () => go(context, const AssistantScreen())),
            ],
          ),
        ),
      ),
    );
  }
}

/* SCREEN 3 */
class AssistantScreen extends StatelessWidget {
  const AssistantScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            children: [
              const SizedBox(height: 50),
              Container(
                width: 220,
                height: 220,
                decoration: BoxDecoration(
                    color: card, borderRadius: BorderRadius.circular(30)),
                child:
                    const Icon(Icons.smart_toy, color: Colors.white, size: 95),
              ),
              const SizedBox(height: 45),
              const Text(
                "AI Health\nAssistant",
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 34,
                    fontWeight: FontWeight.w900),
              ),
              const SizedBox(height: 18),
              const Text(
                "Personalized insights powered by AI diagnostics.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white60),
              ),
              const Spacer(),
              fullButton(
                  "Get Started →", () => go(context, const WelcomeScreen())),
            ],
          ),
        ),
      ),
    );
  }
}

/* SCREEN 4 */
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            children: [
              const Text("VitalAI",
                  style: TextStyle(
                      color: green, fontSize: 28, fontWeight: FontWeight.bold)),
              const SizedBox(height: 40),
              Container(
                height: 220,
                width: double.infinity,
                decoration: BoxDecoration(
                    color: card, borderRadius: BorderRadius.circular(28)),
                child: const Icon(Icons.monitor_heart, color: green, size: 100),
              ),
              const SizedBox(height: 45),
              const Text(
                "Your Health,\nReimagined",
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 36,
                    fontWeight: FontWeight.w900),
              ),
              const SizedBox(height: 18),
              const Text(
                "Experience biometric monitoring powered by AI.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white60),
              ),
              const Spacer(),
              fullButton("Sign In", () => go(context, const SignInScreen())),
            ],
          ),
        ),
      ),
    );
  }
}

/* SCREEN 5 */
class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  InputDecoration inputBox(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Colors.white54),
      filled: true,
      fillColor: card,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            children: [
              const SizedBox(height: 40),
              const Icon(Icons.fingerprint, color: green, size: 65),
              const SizedBox(height: 30),
              const Text("Sign In",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 36,
                      fontWeight: FontWeight.w900)),
              const SizedBox(height: 12),
              const Text("Syncing biometric signature...",
                  style: TextStyle(color: Colors.white60)),
              const SizedBox(height: 35),
              TextField(
                  style: const TextStyle(color: Colors.white),
                  decoration: inputBox("Email Address")),
              const SizedBox(height: 18),
              TextField(
                  obscureText: true,
                  style: const TextStyle(color: Colors.white),
                  decoration: inputBox("Password")),
              const SizedBox(height: 30),
              fullButton(
                  "Sign In", () => go(context, const VerifyPhoneScreen())),
            ],
          ),
        ),
      ),
    );
  }
}

/* SCREEN 6 */
class VerifyPhoneScreen extends StatelessWidget {
  const VerifyPhoneScreen({super.key});

  Widget otpBox() {
    return SizedBox(
      width: 42,
      child: TextField(
        maxLength: 1,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        style: const TextStyle(
            color: green, fontSize: 20, fontWeight: FontWeight.bold),
        decoration: InputDecoration(
          counterText: "",
          filled: true,
          fillColor: card,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            children: [
              const SizedBox(height: 35),
              Container(
                width: 75,
                height: 75,
                decoration: BoxDecoration(
                    color: green.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(18)),
                child: const Icon(Icons.phone_android, color: green, size: 40),
              ),
              const SizedBox(height: 35),
              const Text(
                "Verify Your\nPhone",
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 34,
                    fontWeight: FontWeight.w900),
              ),
              const SizedBox(height: 15),
              const Text(
                "Enter the 6 digit OTP sent to your mobile.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white60),
              ),
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  otpBox(),
                  otpBox(),
                  otpBox(),
                  otpBox(),
                  otpBox(),
                  otpBox()
                ],
              ),
              const Spacer(),
              fullButton(
                  "Verify OTP →", () => go(context, const SignUpStep1Screen())),
            ],
          ),
        ),
      ),
    );
  }
}

/* SCREEN 7 */
class SignUpStep1Screen extends StatelessWidget {
  const SignUpStep1Screen({super.key});

  InputDecoration formInput(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("VitalAI",
                  style: TextStyle(
                      color: green, fontSize: 28, fontWeight: FontWeight.bold)),
              const SizedBox(height: 35),
              const Text("Biometric\nProfile",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 34,
                      fontWeight: FontWeight.w900)),
              const SizedBox(height: 15),
              const Text(
                  "Set up your core metrics for AI-driven health insights.",
                  style: TextStyle(color: Colors.white60)),
              const SizedBox(height: 30),
              Center(
                child: Container(
                  width: 85,
                  height: 85,
                  decoration: BoxDecoration(
                      shape: BoxShape.circle, border: Border.all(color: green)),
                  child: const Icon(Icons.camera_alt_outlined, color: green),
                ),
              ),
              const SizedBox(height: 30),
              TextField(decoration: formInput("First Name")),
              const SizedBox(height: 16),
              TextField(decoration: formInput("Last Name")),
              const SizedBox(height: 16),
              TextField(decoration: formInput("Email Address")),
              const SizedBox(height: 16),
              TextField(decoration: formInput("Mobile Number")),
              const SizedBox(height: 30),
              fullButton(
                  "Continue →", () => go(context, const SuccessScreen())),
            ],
          ),
        ),
      ),
    );
  }
}

/* SCREEN 8 */
class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            children: [
              const SizedBox(height: 90),
              Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                    color: green,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                          color: green.withOpacity(0.25),
                          blurRadius: 35,
                          spreadRadius: 10),
                    ]),
                child: const Icon(Icons.check, color: Colors.black, size: 45),
              ),
              const SizedBox(height: 60),
              const Text("You’re All Set!",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: green, fontSize: 34, fontWeight: FontWeight.w900)),
              const SizedBox(height: 12),
              const Text(
                "Your biometric profile has been successfully synchronized with the AI core.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white60, height: 1.5),
              ),
              const Spacer(),
              fullButton("Go to Dashboard",
                  () => go(context, const DashboardScreen())),
            ],
          ),
        ),
      ),
    );
  }
}

/* SCREEN 9 */
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  Widget dashboardCard(IconData icon, String title, String value) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration:
          BoxDecoration(color: card, borderRadius: BorderRadius.circular(18)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
              backgroundColor: green.withOpacity(0.15),
              child: Icon(icon, color: green)),
          const Spacer(),
          Text(title, style: const TextStyle(color: Colors.white60)),
          const SizedBox(height: 8),
          Text(value,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("VitalAI",
                  style: TextStyle(
                      color: green, fontSize: 28, fontWeight: FontWeight.bold)),
              const SizedBox(height: 30),
              const Text("GOOD MORNING, ALEX",
                  style: TextStyle(color: Colors.white60)),
              const SizedBox(height: 10),
              const Text("Ready for your vitals check?",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 25),
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  children: [
                    dashboardCard(
                        Icons.favorite_border, "Heart Rate", "72 BPM"),
                    dashboardCard(Icons.nightlight_round, "Sleep", "7h 43m"),
                    dashboardCard(Icons.air, "SpO2", "98%"),
                    dashboardCard(Icons.directions_walk, "Steps", "4.2k"),
                  ],
                ),
              ),
              fullButton(
                  "Open Vitals →", () => go(context, const VitalsAIScreen())),
            ],
          ),
        ),
      ),
    );
  }
}

/* SCREEN 10 */
class VitalsAIScreen extends StatelessWidget {
  const VitalsAIScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg2,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Vitalis AI",
                  style: TextStyle(
                      color: green, fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 25),
              const Text("Hello, Alex",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 22),
              const AppCard(
                  child: Text("Profile Setup\n60% Complete\nBlood Type: O+",
                      style: TextStyle(color: Colors.white70, height: 1.7))),
              const AppCard(
                  child: Text("♡ HEART RATE\n72 BPM",
                      style: TextStyle(color: Colors.white, fontSize: 26))),
              const AppCard(
                  child: Text(
                      "Omega-3 Fish Oil\n1000MG • 2 CAPSULES\nNEXT DOSE 12:30 PM",
                      style: TextStyle(color: Colors.white70, height: 1.5))),
              const AppCard(
                  child: Text(
                      "Alex, you are 400ml behind your hydration target.",
                      style: TextStyle(color: Colors.white70))),
              fullButton("Medication Screen →",
                  () => go(context, const MedicationScreen())),
            ],
          ),
        ),
      ),
    );
  }
}

/* SCREEN 11 */
class MedicationScreen extends StatefulWidget {
  const MedicationScreen({super.key});

  @override
  State<MedicationScreen> createState() => _MedicationScreenState();
}

class _MedicationScreenState extends State<MedicationScreen> {
  final TextEditingController medicineController = TextEditingController();
  List<String> medicines = [];

  void addMedicine() {
    if (medicineController.text.trim().isEmpty) return;
    setState(() {
      medicines.add(medicineController.text.trim());
      medicineController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg2,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            children: [
              const Row(
                children: [
                  Icon(Icons.menu, color: green),
                  SizedBox(width: 8),
                  Text("Vitalis AI",
                      style: TextStyle(
                          color: green,
                          fontSize: 22,
                          fontWeight: FontWeight.bold)),
                  Spacer(),
                  CircleAvatar(
                      radius: 15,
                      backgroundColor: card,
                      child: Icon(Icons.person, color: green, size: 18)),
                ],
              ),
              const SizedBox(height: 22),
              const AppCard(
                child: Text(
                  "⚠ Critical Interaction\nLisinopril & Ibuprofen detected. Consult AI Pharmacist.",
                  style: TextStyle(color: Colors.white70, height: 1.5),
                ),
              ),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Add Medication",
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 14),
                    TextField(
                      controller: medicineController,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: "Enter medicine name",
                        hintStyle: const TextStyle(color: Colors.white38),
                        filled: true,
                        fillColor: const Color(0xFF20283A),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                    const SizedBox(height: 14),
                    fullButton("Add Medicine", addMedicine),
                  ],
                ),
              ),
              for (var med in medicines)
                AppCard(
                    child: Text("✓ $med",
                        style: const TextStyle(color: Colors.white70))),
              fullButton("Next →", () => go(context, const LabReportScreen())),
            ],
          ),
        ),
      ),
    );
  }
}

/* SCREEN 12 - NEW LAB REPORT SCREEN */
class LabReportScreen extends StatelessWidget {
  const LabReportScreen({super.key});

  Widget navItem(IconData icon, String text, bool active) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: active ? green : Colors.white54, size: 17),
        Text(text,
            style:
                TextStyle(color: active ? green : Colors.white54, fontSize: 9)),
      ],
    );
  }

  Widget labValue(String title, String value, String status) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(color: Colors.white54, fontSize: 9)),
          const SizedBox(height: 5),
          Text(value,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          const LinearProgressIndicator(
              value: 0.8,
              color: green,
              backgroundColor: Colors.white12,
              minHeight: 4),
          const SizedBox(height: 4),
          Text(status, style: const TextStyle(color: green, fontSize: 9)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF07111F),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(14),
          child: Column(
            children: [
              const Row(
                children: [
                  Icon(Icons.menu, color: green, size: 18),
                  SizedBox(width: 6),
                  Text("Vitalis AI",
                      style: TextStyle(
                          color: green,
                          fontSize: 18,
                          fontWeight: FontWeight.bold)),
                  Spacer(),
                  CircleAvatar(radius: 15, backgroundColor: Color(0xFF101827)),
                ],
              ),
              const SizedBox(height: 14),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF071827),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: green.withOpacity(0.6)),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.monitor_heart, color: green, size: 20),
                    SizedBox(width: 10),
                    Expanded(
                        child: Text("DEVICE SYNC\nDexcom G6",
                            style:
                                TextStyle(color: Colors.white, height: 1.4))),
                    Text("Last Reading: 2m ago\n98 mg/dL",
                        textAlign: TextAlign.right,
                        style: TextStyle(color: Colors.white70, fontSize: 11)),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              AppCard(
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 24,
                      backgroundColor: green.withOpacity(0.15),
                      child:
                          const Icon(Icons.cloud_upload_outlined, color: green),
                    ),
                    const SizedBox(height: 14),
                    const Text("Upload Lab Report",
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    const Text("Supports PDF, JPEG, or DICOM formats.",
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white54, fontSize: 11)),
                    const SizedBox(height: 14),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: green),
                      onPressed: () {},
                      child: const Text("Select File",
                          style: TextStyle(color: Colors.black)),
                    ),
                  ],
                ),
              ),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.science, color: green, size: 16),
                        SizedBox(width: 6),
                        Text("Metabolic Panel",
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold)),
                        Spacer(),
                        Text("ANALYZED",
                            style: TextStyle(color: green, fontSize: 10)),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        labValue("GLUCOSE", "92 mg/dL", "Optimal Range"),
                        const SizedBox(width: 20),
                        labValue("CREATININE", "0.85 mg/dL", "Normal"),
                      ],
                    ),
                  ],
                ),
              ),
              const AppCard(
                child: SizedBox(
                  height: 120,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.bar_chart, color: green, size: 16),
                          SizedBox(width: 6),
                          Text("Activity vs Rest Heart Rate",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold)),
                        ],
                      ),
                      Spacer(),
                      Center(
                        child: Text(
                          "MON        TUE        WED        THU\n\n● Activity      ● Rest",
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.white54, fontSize: 10),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              AppCard(
                child: Column(
                  children: [
                    const CircleAvatar(
                      radius: 32,
                      backgroundColor: Colors.white10,
                      child: Icon(Icons.search, color: Colors.white38),
                    ),
                    const SizedBox(height: 14),
                    const Text("No Active Prescriptions",
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    const Text(
                      "You currently have no prescription medications linked to your health profile.",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white54, fontSize: 11),
                    ),
                    const SizedBox(height: 14),
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: green)),
                      onPressed: () =>
                          go(context, const DetailedVitalsScreen()),
                      child: const Text("+ Add Prescription",
                          style: TextStyle(color: green)),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                    color: const Color(0xFF071827),
                    borderRadius: BorderRadius.circular(12)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    navItem(Icons.home_outlined, "Home", false),
                    navItem(Icons.calendar_month, "Meds", false),
                    navItem(Icons.favorite, "Vitals", true),
                    navItem(Icons.smart_toy_outlined, "AI Chat", false),
                    navItem(Icons.article_outlined, "Insights", false),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              fullButton(
                  "Next →", () => go(context, const DetailedVitalsScreen())),
            ],
          ),
        ),
      ),
    );
  }
}

/* SCREEN 13 */
class DetailedVitalsScreen extends StatelessWidget {
  const DetailedVitalsScreen({super.key});

  Widget vitalsCard(String text) {
    return AppCard(
        child: Text(text,
            style: const TextStyle(color: Colors.white70, height: 1.5)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg2,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Daily Telemetry",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 18),
              vitalsCard("♡ HEART RATE\n72 BPM\nResting • Updated 1s ago"),
              vitalsCard(
                  "PRESSURE: 118/79 mmHg\nOXYGEN: 98%\nBLOOD GLUCOSE: 94 mg/dL"),
              vitalsCard("SLEEP ANALYSIS\n7h 42m\nScore: 88"),
              vitalsCard("DAILY ACTIVITY\n8,432 steps\n84% completed"),
              vitalsCard(
                  "VITALS INSIGHT\nVitals are stable within your personal clinical baseline."),
              fullButton("Generate Clinical Report →",
                  () => go(context, const ClinicalReportScreen())),
            ],
          ),
        ),
      ),
    );
  }
}

/* SCREEN 14 */
class ClinicalReportScreen extends StatelessWidget {
  const ClinicalReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            children: [
              const SizedBox(height: 40),
              const Icon(Icons.assignment_turned_in, color: green, size: 90),
              const SizedBox(height: 25),
              const Text("Report Generated",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: green, fontSize: 32, fontWeight: FontWeight.bold)),
              const SizedBox(height: 25),
              const AppCard(
                child: Text(
                  "Patient: Alex\n\nHeart Rate: 72 BPM\nBlood Pressure: 118/79 mmHg\nOxygen Level: 98%\nBlood Glucose: 94 mg/dL\nSleep: 7h 42m\nActivity: 8,432 steps\n\nAI Insight:\nVitals are stable.",
                  style: TextStyle(
                      color: Colors.white70, fontSize: 15, height: 1.7),
                ),
              ),
              const Spacer(),
              fullButton("AI Chat →", () => go(context, const AIChatScreen())),
            ],
          ),
        ),
      ),
    );
  }
}

/* SCREEN 15 */
class AIChatScreen extends StatefulWidget {
  const AIChatScreen({super.key});

  @override
  State<AIChatScreen> createState() => _AIChatScreenState();
}

class _AIChatScreenState extends State<AIChatScreen> {
  final TextEditingController chatController = TextEditingController();
  List<String> messages = [
    "Vitalis AI: Hello Alex, how are you feeling today?",
  ];

  void sendMessage() {
    if (chatController.text.trim().isEmpty) return;
    setState(() {
      messages.add(chatController.text.trim());
      messages.add("Vitalis AI: Stay hydrated and monitor your symptoms.");
      chatController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg2,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            children: [
              const Text("AI Health Chat",
                  style: TextStyle(
                      color: green, fontSize: 28, fontWeight: FontWeight.bold)),
              const SizedBox(height: 25),
              for (var msg in messages)
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: msg.startsWith("Vitalis AI")
                        ? const Color(0xFF20283A)
                        : green,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    msg,
                    style: TextStyle(
                        color: msg.startsWith("Vitalis AI")
                            ? Colors.white70
                            : Colors.black),
                  ),
                ),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: chatController,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: "Type health question...",
                        hintStyle: const TextStyle(color: Colors.white38),
                        filled: true,
                        fillColor: const Color(0xFF20283A),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14)),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  CircleAvatar(
                    backgroundColor: green,
                    child: IconButton(
                      icon: const Icon(Icons.send, color: Colors.black),
                      onPressed: sendMessage,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 28),
              GestureDetector(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Microphone enabled")),
                  );
                },
                child: Container(
                  width: 75,
                  height: 75,
                  decoration:
                      const BoxDecoration(color: green, shape: BoxShape.circle),
                  child: const Icon(Icons.mic, color: Colors.black, size: 35),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
