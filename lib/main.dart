import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sun Smart',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final DatabaseReference _sensorsRef =
      FirebaseDatabase.instance.ref().child('sensors');
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<User?> _signInAnonymously() async {
    try {
      final userCredential = await _auth.signInAnonymously();
      return userCredential.user;
    } catch (e) {
      print('Failed to sign in anonymously: $e');
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sun Smart'),
      ),
      body: FutureBuilder<User?>(
        future: _signInAnonymously(),
        builder: (context, authSnapshot) {
          if (authSnapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (authSnapshot.hasError || !authSnapshot.hasData) {
            return const Center(
              child: Text('Failed to authenticate.'),
            );
          }

          return StreamBuilder(
            stream: _sensorsRef.onValue,
            builder: (context, snapshot) {
              if (snapshot.hasData &&
                  !snapshot.hasError &&
                  snapshot.data!.snapshot.value != null) {
                final data =
                    snapshot.data!.snapshot.value as Map<dynamic, dynamic>;
                final uvIndex = data['uv'] ?? 0;
                final temperature = data['temperature'] ?? 0;
                final humidity = data['humidity'] ?? 0;

                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      const Text(
                        'Live Sensor Readings',
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 20),
                      Text('UV Index: $uvIndex'),
                      const SizedBox(height: 10),
                      Text('Temperature: $temperature'),
                      const SizedBox(height: 10),
                      Text('Humidity: $humidity'),
                    ],
                  ),
                );
              } else {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }
            },
          );
        },
      ),
    );
  }
}
