
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback onLogout;

  const HomeScreen({super.key, required this.onLogout});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Future<DataSnapshot>? _futureData;

  @override
  void initState() {
    super.initState();
    _futureData = FirebaseDatabase.instance.ref().get();
  }

  void _refreshData() {
    setState(() {
      _futureData = FirebaseDatabase.instance.ref().get();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SunSmart Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: widget.onLogout,
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _refreshData,
          ),
        ],
      ),
      body: FutureBuilder(
        future: _futureData,
        builder: (context, AsyncSnapshot<DataSnapshot> snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          if (!snapshot.hasData || snapshot.data?.value == null) {
            return const Center(child: Text('No data available from Firebase.'));
          }

          try {
            final data =
                Map<String, dynamic>.from(snapshot.data!.value as Map);
            final temperature = data['Temperature_C'];
            final humidity = data['Humidity'];
            final power = data['Power_WattsPerSqMeter'];
            final rain = data['Rain'];
            final azimuth = data['SunDir']['Azimuth'];
            final elevation = data['SunDir']['Elevation'];

            return ListView(
              padding: const EdgeInsets.all(8.0),
              children: [
                const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Center(
                    child: Text(
                      'Live Panel Status',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                _buildDataCard(Icons.thermostat, 'Temperature', '$temperature °C'),
                _buildDataCard(Icons.water_drop, 'Humidity', '$humidity %'),
                _buildDataCard(Icons.power, 'Power', '$power W/m²'),
                _buildDataCard(Icons.cloud, 'Rain Detection', rain.toString()),
                _buildDataCard(
                    Icons.explore, 'Direction', 'Az: $azimuth / El: $elevation'),
              ],
            );
          } catch (e) {
            final rawData = snapshot.data!.value;
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  'Error parsing data. Raw data from Firebase: ${rawData.toString()}',
                ),
              ),
            );
          }
        },
      ),
    );
  }

  Widget _buildDataCard(IconData icon, String title, String value) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Icon(icon, color: Theme.of(context).primaryColor),
            const SizedBox(width: 16.0),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            const Spacer(),
            Expanded(
              child: Text(
                value,
                style: const TextStyle(fontSize: 16),
                textAlign: TextAlign.right,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
