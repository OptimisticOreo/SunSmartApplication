import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'firebase_options.dart';

// It looks like you have not configured your app with firebase yet,
// To integrate firebase with your app you need to create a Firebase project and register your app.
// After registering your app, you need to download the `google-services.json` file and place it in your project's `android/app` directory.
// You also need to add the Firebase SDK to your app.
// I can help you with that. I will add the necessary dependencies to your `pubspec.yaml` file.
// I will also modify your `android/build.gradle` and `android/app/build.gradle` files to include the google-services plugin.
// Then I will initialize Firebase in your `main.dart` file.
// I will also modify your `DashboardPage` to display the live sensor data from Firestore.
//
// I will start by adding the dependencies to your `pubspec.yaml` file.
// I will then modify your `android/build.gradle` and `android/app/build.gradle` files.
// After that, I will initialize Firebase in your `main.dart` file.
// Finally, I will modify your `DashboardPage` to display the live sensor data from Firestore.

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // You need to generate the firebase_options.dart file by running the `flutterfire configure` command in your terminal.
  // This will create a `lib/firebase_options.dart` file in your project.
  // I cannot do that for you, so I will assume you have already done it.
  await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform);
  runApp(const SunSmartApp());
}

class SunSmartApp extends StatelessWidget {
  const SunSmartApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SunSmart',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.orange),
      home: const LoginPage(),
    );
  }
}

// ---------------------- LOGIN PAGE ----------------------

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final userCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  bool _isPasswordVisible = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () => _showWelcomePopup());
  }

  void _showWelcomePopup() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        title: const Text('Welcome to SunSmart'),
        content: const Text(
          'Control the Sun, Optimize the Future.',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontStyle: FontStyle.italic,
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: Colors.deepOrange,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Let’s Go',
              style: TextStyle(color: Colors.deepOrange),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange.shade50,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 60),
        child: Column(
          children: [
            Image.asset('assets/sun_smart.jpg', height: 150),
            const SizedBox(height: 20),
            TextField(
              controller: userCtrl,
              decoration: InputDecoration(
                labelText: 'Username',
                prefixIcon: const Icon(Icons.person),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: passCtrl,
              obscureText: !_isPasswordVisible,
              decoration: InputDecoration(
                labelText: 'Password',
                prefixIcon: const Icon(Icons.lock),
                suffixIcon: IconButton(
                  icon: Icon(
                    _isPasswordVisible
                        ? Icons.visibility
                        : Icons.visibility_off,
                  ),
                  onPressed: () {
                    setState(() {
                      _isPasswordVisible = !_isPasswordVisible;
                    });
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: const Text("Reset Password"),
                      content: const Text(
                        "Password reset is not available yet.",
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text("OK"),
                        ),
                      ],
                    ),
                  );
                },
                child: const Text(
                  'Forgot Password?',
                  style: TextStyle(color: Colors.deepOrange),
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                if (userCtrl.text.trim().toLowerCase() == 'admin' &&
                    passCtrl.text.trim().toLowerCase() == 'admin') {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const DashboardPage()),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Invalid credentials')),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepOrange,
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 12,
                ),
              ),
              child: const Text('Login'),
            ),
            const SizedBox(height: 15),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const RegisterPage()),
                );
              },
              child: const Text(
                'New here? Create an account',
                style: TextStyle(color: Colors.deepOrange),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------- REGISTER PAGE ----------------------

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final nameCtrl = TextEditingController();
    final emailCtrl = TextEditingController();
    final passCtrl = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('Register')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'Full Name'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: emailCtrl,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: passCtrl,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Password'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Account registered (demo)')),
                );
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepOrange,
              ),
              child: const Text('Register'),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------- DASHBOARD PAGE ----------------------

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  _DashboardPageState createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final Stream<QuerySnapshot> _sensorsStream =
      FirebaseFirestore.instance.collection('sensors').snapshots();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("SunSmart Dashboard"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: "Logout",
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
              );
            },
          ),
        ],
      ),
      backgroundColor: Colors.orange.shade50,
      body: StreamBuilder<QuerySnapshot>(
        stream: _sensorsStream,
        builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Something went wrong'));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final data = snapshot.data!.docs.first.data() as Map<String, dynamic>;

          return Padding(
            padding: const EdgeInsets.all(20),
            child: ListView(
              children: [
                const Text(
                  "Live Panel Status",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                _buildCard(
                  context,
                  "🌡️ Temperature",
                  "${data['temperature']} °C",
                  const TemperaturePage(),
                ),
                _buildCard(
                    context, "💧 Humidity", "${data['humidity']}%", const HumidityPage()),
                _buildCard(
                    context, "💡 Power", "${data['power']} W/m²", const PowerPage()),
                _buildCard(context, "🌧️ Rain Detection", data['rain'] ? "Yes" : "No",
                    const RainPage()),
                _buildCard(
                  context,
                  "🧭 Direction",
                  "Az: ${data['azimuth']}° / El: ${data['elevation']}°",
                  const DirectionPage(),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildCard(
    BuildContext context,
    String label,
    String value,
    Widget page,
  ) {
    return GestureDetector(
      onTap: () =>
          Navigator.push(context, MaterialPageRoute(builder: (_) => page)),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            Text(
              value,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------- DETAIL PAGES ----------------------

class TemperaturePage extends StatelessWidget {
  const TemperaturePage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text("Temperature Details")),
        body: const Center(
          child: Text("Temperature graph and data coming soon..."),
        ),
      );
}

class HumidityPage extends StatelessWidget {
  const HumidityPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text("Humidity Details")),
        body: const Center(child: Text("Humidity data and graph coming soon...")),
      );
}

class PowerPage extends StatelessWidget {
  const PowerPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text("Power Output Details")),
        body: const Center(child: Text("Power output and graph coming soon...")),
      );
}

class RainPage extends StatelessWidget {
  const RainPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text("Rain Detection Details")),
        body: const Center(
          child: Text("Rain history and predictions coming soon..."),
        ),
      );
}

class DirectionPage extends StatelessWidget {
  const DirectionPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text("Panel Direction Details")),
        body: const Center(
          child: Text("Azimuth and Elevation tracking info coming soon..."),
        ),
      );
}