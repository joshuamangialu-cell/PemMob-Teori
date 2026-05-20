import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// 1. TEMA WARNA
class AppColors {
  static const darkBg = Color(0xFF0A0E0E);
  static const cardBg = Color(0xFF1C1E1D);
  static const neonGreen = Color(0xFF14FE1B);
  static const textMain = Colors.white;
  static const textSecondary = Color(0xFF8B8B8B);
}

// 2. APLIKASI UTAMA
class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tugas TM10 Navigasi Routing',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.darkBg,
        fontFamily: 'Sans',
      ),
      home: const ProfileScreen(),
    );
  }
}

// 3. KERANGKA HALAMAN PROFIL
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          children: [
            _buildTopBar(),
            const SizedBox(height: 35),
            _buildAvatarSection(),
            const SizedBox(height: 20),
            _buildInfoText(),
            const SizedBox(height: 30),
            _buildActionButtons(context), // Mengirim context untuk routing navigasi
            const SizedBox(height: 25),
            _buildStatsCards(),
            const SizedBox(height: 25),
            _buildMenuOptions(),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: const [
        Icon(Icons.arrow_back, color: Colors.white),
        Text(
          'Profile',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        Icon(Icons.settings_outlined, color: Colors.white),
      ],
    );
  }

  Widget _buildAvatarSection() {
    return Center(
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 140,
            height: 140,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.neonGreen, width: 2),
              boxShadow: [
                BoxShadow(
                  color: AppColors.neonGreen.withOpacity(0.4),
                  spreadRadius: 5,
                  blurRadius: 20,
                ),
              ],
            ),
          ),
          const CircleAvatar(
            radius: 65,
            backgroundColor: AppColors.cardBg,
            backgroundImage: AssetImage('assets/profil.jpeg'),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoText() {
    return Column(
      children: const [
        Text(
          "Joshua Charis",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textMain),
        ),
        SizedBox(height: 5),
        Text(
          'Sistem Informasi',
          style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
        ),
      ],
    );
  }

  // PENAMBAHAN TUGAS TM10: GESTURE DETECTOR UNTUK ROUTING
  Widget _buildActionButtons(BuildContext context) {
    return Row(
      children: [
        // Tombol EDIT PROFILE
        Expanded(
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const EditProfileScreen()),
              );
            },
            child: Container(
              height: 45,
              decoration: BoxDecoration(
                color: AppColors.neonGreen,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.neonGreen.withOpacity(0.5),
                    spreadRadius: 1,
                    blurRadius: 10,
                  ),
                ],
              ),
              child: const Center(
                child: Text(
                  'EDIT PROFILE',
                  style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 13),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 15),
        // Tombol SHARE
        Expanded(
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ShareScreen()),
              );
            },
            child: Container(
              height: 45,
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.neonGreen, width: 1.5),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Center(
                child: Text(
                  'SHARE',
                  style: TextStyle(color: AppColors.neonGreen, fontWeight: FontWeight.bold, fontSize: 13),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStatsCards() {
    return Row(
      children: [
        Expanded(child: _buildSingleStatCard(Icons.school_outlined, "YEAR", "2024")),
        const SizedBox(width: 15),
        Expanded(child: _buildSingleStatCard(Icons.star_border_outlined, "GPA", "3.74")),
      ],
    );
  }

  Widget _buildSingleStatCard(IconData icon, String label, String value) {
    return Container(
      height: 100,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, color: AppColors.neonGreen, size: 18),
              const SizedBox(width: 8),
              Text(label, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
            ],
          ),
          Text(
            value,
            style: const TextStyle(color: AppColors.textMain, fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuOptions() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          _buildMenuRow(Icons.history, 'Academic History'),
          const Divider(color: AppColors.darkBg, height: 1, thickness: 1),
          _buildMenuRow(Icons.badge_outlined, 'Certificates'),
          const Divider(color: AppColors.darkBg, height: 1, thickness: 1),
          _buildMenuRow(Icons.security_outlined, 'Account Privacy'),
        ],
      ),
    );
  }

  Widget _buildMenuRow(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon, color: AppColors.textSecondary),
      title: Text(title, style: const TextStyle(color: AppColors.textMain, fontSize: 14)),
      trailing: const Icon(Icons.chevron_right, color: AppColors.textSecondary),
    );
  }
}

// ============================================================================
// HALAMAN 1: EDIT PROFILE (Target Routing 1)
// ============================================================================
class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.darkBg,
        elevation: 0,
        title: const Text('Edit profile', style: TextStyle(color: AppColors.textMain)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        children: [
          // Bagian Foto Profil
          Center(
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 50,
                  backgroundColor: AppColors.cardBg,
                  backgroundImage: AssetImage('assets/profil.jpeg'), // Memanggil foto yang sama
                ),
                const SizedBox(height: 15),
                const Text(
                  'Edit picture or avatar',
                  style: TextStyle(color: AppColors.neonGreen, fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
          
          // Kolom Input Nama
          _buildInputField('Name', 'Joshua Charis Giovanni Mangialu'),
          const SizedBox(height: 20),
          
          // Kolom Input Prodi
          _buildInputField('Program Studi', 'Sistem Informasi'),
        ],
      ),
    );
  }

  // Fungsi bantuan untuk membuat kolom input berulang agar kode rapi
  Widget _buildInputField(String label, String initialValue) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(color: AppColors.textSecondary, fontSize: 14),
        ),
        const SizedBox(height: 8),
        TextFormField(
          initialValue: initialValue,
          style: const TextStyle(color: AppColors.textMain),
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.cardBg,
            contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide(color: Colors.grey.withOpacity(0.3)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: const BorderSide(color: AppColors.neonGreen, width: 2),
            ),
          ),
        ),
      ],
    );
  }
}

// ============================================================================
// HALAMAN 2: SHARE PROFILE (Target Routing 2)
// ============================================================================
class ShareScreen extends StatelessWidget {
  const ShareScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.darkBg,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: const Icon(Icons.qr_code_scanner, color: AppColors.neonGreen),
            onPressed: () {},
          )
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Kartu Barcode (QR Code)
            Container(
              width: 250,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.neonGreen.withOpacity(0.3),
                    spreadRadius: 5,
                    blurRadius: 30,
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Menggunakan ikon bawaan agar tidak perlu install package tambahan
                  const Icon(Icons.qr_code_2, size: 180, color: Colors.black),
                  const SizedBox(height: 10),
                  const Text(
                    '@JOSHUACHARIS',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 50),
            
            // Barisan Tombol Aksi
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildShareActionButton(Icons.share_outlined, 'Share profile'),
                _buildShareActionButton(Icons.link, 'Copy link'),
                _buildShareActionButton(Icons.download_outlined, 'Download'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Fungsi bantuan untuk membuat tombol aksi share
  Widget _buildShareActionButton(IconData icon, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: AppColors.cardBg,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.neonGreen.withOpacity(0.5), width: 1),
          ),
          child: Icon(icon, color: AppColors.textMain, size: 25),
        ),
        const SizedBox(height: 10),
        Text(
          label,
          style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
        ),
      ],
    );
  }
}