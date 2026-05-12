import 'package:flutter/material.dart';

void main() {
  runApp(const JagoApp());
}

class JagoApp extends StatelessWidget {
  const JagoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Jago Clone',
      theme: ThemeData(
        primarySwatch: Colors.orange,
        fontFamily: 'sans-serif',
      ),
      home: const HomePage(),
    );
  }
}

// Model untuk item Menu
class Menu {
  final String nama;
  final int harga;
  final IconData ikon;
  final Color warna;

  Menu({required this.nama, required this.harga, required this.ikon, required this.warna});
}

// Model untuk riwayat pesanan
class Pesanan {
  final String namaItem;
  final int harga;
  final String waktu;

  Pesanan({required this.namaItem, required this.harga, required this.waktu});
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // DATA STATE
  int saldoUtama = 1000000;
  List<Pesanan> riwayatPesanan = [];

  final List<Menu> daftarMenu = [
    Menu(nama: "Paket Nasi", harga: 25000, ikon: Icons.rice_bowl, warna: Colors.orange),
    Menu(nama: "Ayam Goreng", harga: 15000, ikon: Icons.kebab_dining, warna: Colors.red),
    Menu(nama: "Es Jeruk", harga: 5000, ikon: Icons.local_drink, warna: Colors.amber),
    Menu(nama: "Kopi Jago", harga: 12000, ikon: Icons.coffee, warna: Colors.brown),
  ];

  // FUNGSI PESAN (TAMBAH DATA KE KOLOM BAWAH)
  void buatPesanan(Menu menu) {
    setState(() {
      // Tambah riwayat
      riwayatPesanan.insert(0, Pesanan(
        namaItem: menu.nama,
        harga: menu.harga,
        waktu: "${DateTime.now().hour}:${DateTime.now().minute.toString().padLeft(2, '0')}",
      ));
      // Saldo bertambah (Anggap kita penjual)
      saldoUtama += menu.harga;
    });

    // PROGRAM PESAN/NOTIFIKASI
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("🔔 Pesanan Baru: ${menu.nama} Masuk!"),
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.green,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text("Kantong Jago", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        actions: const [
          Icon(Icons.search, color: Colors.black),
          SizedBox(width: 15),
          Icon(Icons.person_outline, color: Colors.black),
          SizedBox(width: 15),
        ],
      ),
      body: Column(
        children: [
          // 1. KOTAK SALDO UTAMA
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: const Color(0xFFFFD54F), // Kuning Jago
              borderRadius: BorderRadius.circular(25),
            ),
            child: Column(
              children: [
                const Text("Total Pendapatan", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                const SizedBox(height: 8),
                Text(
                  "Rp ${saldoUtama.toString()}",
                  style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _fiturItem(Icons.send, "Kirim"),
                    _fiturItem(Icons.add, "Tambah"),
                    _fiturItem(Icons.payment, "Bayar"),
                  ],
                )
              ],
            ),
          ),

          // 2. DAFTAR MENU (ORANG PESAN DI SINI)
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Align(
                alignment: Alignment.centerLeft,
                child: Text("Daftar Menu (Klik untuk Pesan)", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold))),
          ),
          SizedBox(
            height: 120,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              itemCount: daftarMenu.length,
              itemBuilder: (context, index) {
                final item = daftarMenu[index];
                return GestureDetector(
                  onTap: () => buatPesanan(item),
                  child: Container(
                    width: 100,
                    margin: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(item.ikon, color: item.warna, size: 30),
                        const SizedBox(height: 8),
                        Text(item.nama, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                        Text("Rp ${item.harga}", style: const TextStyle(fontSize: 10, color: Colors.grey)),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // 3. KOLOM PESANAN MASUK (RIWAYAT)
          const SizedBox(height: 10),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Align(
                alignment: Alignment.centerLeft,
                child: Text("Pesanan Masuk", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold))),
          ),
          Expanded(
            child: Container(
              margin: const EdgeInsets.only(top: 10),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: riwayatPesanan.isEmpty
                  ? const Center(child: Text("Belum ada pesanan masuk"))
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: riwayatPesanan.length,
                      itemBuilder: (context, index) {
                        final p = riwayatPesanan[index];
                        return Card(
                          elevation: 0,
                          margin: const EdgeInsets.only(bottom: 12),
                          color: const Color(0xFFF9F9F9),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                          child: ListTile(
                            leading: const CircleAvatar(
                              backgroundColor: Colors.orangeAccent,
                              child: Icon(Icons.shopping_cart, color: Colors.white),
                            ),
                            title: Text(p.namaItem, style: const TextStyle(fontWeight: FontWeight.bold)),
                            subtitle: Text("Waktu: ${p.waktu}"),
                            trailing: Text(
                              "+Rp ${p.harga}",
                              style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget kecil untuk tombol fitur
  Widget _fiturItem(IconData icon, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
          child: Icon(icon, size: 20),
        ),
        const SizedBox(height: 6),
        Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
      ],
    );
  }
}