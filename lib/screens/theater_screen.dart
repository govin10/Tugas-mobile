import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

class TheaterScreen extends StatefulWidget {
  const TheaterScreen({super.key});

  @override
  State<TheaterScreen> createState() => _TheaterScreenState();
}

class _TheaterScreenState extends State<TheaterScreen> {
  String locationText = 'Mencari lokasi...';

  @override
  void initState() {
    super.initState();
    _determinePosition();
  }

  Future<void> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    // cek service
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      setState(() {
        locationText = 'Layanan lokasi mati. Aktifkan GPS.';
      });
      return;
    }

    // cek permission
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        setState(() {
          locationText = 'Izin lokasi ditolak.';
        });
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      setState(() {
        locationText = 'Izin lokasi diblokir (deniedForever). Atur di pengaturan.';
      });
      return;
    }

    // kalau sudah oke
    Position position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
    setState(() {
      locationText = 'Lat: ${position.latitude.toStringAsFixed(5)}, Lon: ${position.longitude.toStringAsFixed(5)}';
    });
  }

  @override
  Widget build(BuildContext context) {
    final theaters = ['XI CINEMA', 'PONDOK KELAPA 21', 'CGV', 'CINEPOLIS', 'CP MALL', 'HERMES'];

    return Scaffold(
      appBar: AppBar(
        title: const Text('THEATER'),
        backgroundColor: const Color(0xFF3B3A5B),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            Row(
              children: [
                const Icon(Icons.location_on, color: Color(0xFF3B3A5B)),
                const SizedBox(width: 8),
                Expanded(child: Text(locationText)),
                IconButton(
                  icon: const Icon(Icons.refresh),
                  onPressed: _determinePosition,
                )
              ],
            ),
            const SizedBox(height: 14),
            Expanded(
              child: ListView.builder(
                itemCount: theaters.length,
                itemBuilder: (context, idx) {
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: ListTile(
                      title: Text(theaters[idx], style: const TextStyle(fontWeight: FontWeight.bold)),
                      trailing: const Icon(Icons.expand_more),
                      onTap: () {
                        // bisa ditambah expand / navigasi detail theater
                        showModalBottomSheet(
                          context: context,
                          builder: (_) => Container(
                            padding: const EdgeInsets.all(16),
                            height: 180,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(theaters[idx], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                                const SizedBox(height: 10),
                                const Text('Jakarta, 24/7, Mall.'),
                                const SizedBox(height: 8),
                                ElevatedButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: const Text('Tutup'),
                                )
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}