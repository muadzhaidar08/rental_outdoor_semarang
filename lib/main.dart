import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart'; // Jangan lupa tambah package ini di pubspec.yaml

void main() {
  runApp(const ROSLandingPage());
}

class ROSLandingPage extends StatelessWidget {
  const ROSLandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Colors.orangeAccent,
        scaffoldBackgroundColor: const Color(0xFF121212), // Dark theme
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Fungsi buat direct ke WA admin ROS
  void _launchWA() async {
    final Uri url = Uri.parse('https://wa.me/6289621031999');
    if (!await launchUrl(url)) throw 'Could not launch $url';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('RENTAL OUTDOOR SEMARANG', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.black,
        actions: [
          TextButton(onPressed: _launchWA, child: const Text('Hubungi Kami', style: TextStyle(color: Colors.orangeAccent))),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // --- HERO SECTION ---
            Container(
              height: 400,
              width: double.infinity,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage('https://images.unsplash.com/photo-1504280390367-361c6d9f38f4?q=80&w=2070'), // Placeholder image gunung
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(Colors.black54, BlendMode.darken),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("MUNCAK ASIK, DOMPET GAK TERUSIK", textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
                  const SizedBox(height: 10),
                  const Text("Sewa Alat Outdoor Termurah & Terlengkap di Semarang", 
                      style: TextStyle(fontSize: 18, color: Colors.white70)),
                  const SizedBox(height: 30),
                  ElevatedButton(
                    onPressed: _launchWA,
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.orangeAccent, padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15)),
                    child: const Text("CEK KATALOG & BOOKING", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),

            // --- SERVICES SECTION ---
            Padding(
              padding: const EdgeInsets.all(40.0),
              child: Wrap(
                spacing: 20,
                runSpacing: 20,
                alignment: WrapAlignment.center,
                children: const [
                  InfoCard(icon: Icons.delivery_dining, title: "Antar-Jemput / COD", desc: "Area Semarang & Sekitarnya"),
                  InfoCard(icon: Icons.payments, title: "Harga Pelajar", desc: "Paling murah, kualitas mewah"),
                  InfoCard(icon: Icons.clean_hands, title: "Alat Higienis", desc: "Tenda & Sleeping Bag selalu bersih"),
                ],
              ),
            ),

            // --- PRICE LIST PREVIEW ---
            const Text("PREVIEW ALAT & HARGA", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: MediaQuery.of(context).size.width > 600 ? 3 : 1,
                childAspectRatio: 3,
                children: const [
                  PriceItem(item: "Tenda Kap 2-3", price: "25k / Malam"),
                  PriceItem(item: "Carrier 40L - 60L", price: "25k / Malam"),
                  PriceItem(item: "Sepatu Gunung", price: "25k / Malam"),
                  PriceItem(item: "Tenda Kap 4-5 Fiber", price: "40k / Malam"),
                  PriceItem(item: "Tenda Kap 6-7 Fiber", price: "65k / Malam"),
                ],
              ),
            ),
            
            const SizedBox(height: 50),
            // Footer
            Container(
              padding: const EdgeInsets.all(20),
              color: Colors.black,
              width: double.infinity,
              child: const Text("© 2026 Rental Outdoor Semarang (ROS).", textAlign: TextAlign.center),
            )
          ],
        ),
      ),
    );
  }
}

class InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String desc;
  const InfoCard({super.key, required this.icon, required this.title, required this.desc});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 250,
      child: Column(
        children: [
          Icon(icon, size: 50, color: Colors.orangeAccent),
          const SizedBox(height: 10),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          Text(desc, textAlign: TextAlign.center, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}

class PriceItem extends StatelessWidget {
  final String item;
  final String price;
  const PriceItem({super.key, required this.item, required this.price});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.grey[900],
      child: ListTile(
        leading: const Icon(Icons.hiking, color: Colors.orangeAccent),
        title: Text(item),
        trailing: Text(price, style: const TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }
}