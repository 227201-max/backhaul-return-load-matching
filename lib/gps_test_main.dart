import 'package:flutter/material.dart';
import 'services/location_service.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: GpsTestPage(),
  ));
}

class GpsTestPage extends StatefulWidget {
  const GpsTestPage({super.key});

  @override
  State<GpsTestPage> createState() => _GpsTestPageState();
}

class _GpsTestPageState extends State<GpsTestPage> {
  String result = 'No location obtained';
  bool isLoading = false;

  Future<void> getLocation() async {
    setState(() {
      isLoading = true;
      result = 'Getting location...';
    });

    try {
      final position =
      await LocationService.getCurrentLocation();

      if (!mounted) return;

      setState(() {
        result =
        'Latitude: ${position.latitude}\n'
            'Longitude: ${position.longitude}';
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        result = e.toString();
      });
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BackHaul - GPS Test'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.location_on,
                size: 80,
                color: Colors.blue,
              ),
              const SizedBox(height: 20),
              Text(
                result,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: isLoading ? null : getLocation,
                child: const Text('Use My Current Location'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}