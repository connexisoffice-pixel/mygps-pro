import 'package:flutter/material.dart';

void main() {
  runApp(const MyGpsProApp());
}

class MyGpsProApp extends StatelessWidget {
  const MyGpsProApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MyGPS Pro',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const TrackerHomePage(),
    );
  }
}

class TrackerHomePage extends StatefulWidget {
  const TrackerHomePage({super.key});

  @override
  State<TrackerHomePage> createState() => _TrackerHomePageState();
}

class _TrackerHomePageState extends State<TrackerHomePage> {
  final TextEditingController _serverController = TextEditingController(
    text: 'http://192.168.15.125:8082',
  );
  final TextEditingController _imeiController = TextEditingController(
    text: '861522080113179',
  );

  String _statusMessage = 'Ready to connect GT06 (Port 5023) & FM1110 (Port 5027)';

  void _saveSettings() {
    setState(() {
      _statusMessage =
          'Saved Server: ${_serverController.text.trim()} | IMEI: ${_imeiController.text.trim()}';
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Server & IMEI settings updated!')),
    );
  }

  @override
  void dispose() {
    _serverController.dispose();
    _imeiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MyGPS Pro Tracker'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Traccar Server Settings',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _serverController,
                      decoration: const InputDecoration(
                        labelText: 'Server URL (e.g. http://192.168.15.125:8082)',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _imeiController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Tracker 15-Digit IMEI',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton.icon(
                      onPressed: _saveSettings,
                      icon: const Icon(Icons.save),
                      label: const Text('Save Configuration'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            Card(
              color: Colors.blue.shade50,
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Status & Quick Ports',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    Text(_statusMessage),
                    const SizedBox(height: 8),
                    const Text('• GT06 / MiCODUS / Concox Port: 5023'),
                    const Text('• Teltonika FM1110 Port: 5027'),
                    const Text('• Web / API Port: 8082'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
