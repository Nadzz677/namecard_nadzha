import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  bool isFrontPage = true;

  void togglePage() {
    setState(() {
      isFrontPage = !isFrontPage;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: const Color(0xFF192231),
      body: Center(
        child: Container(
          width: 320,
          height: 550,
          decoration: BoxDecoration(
            color: const Color(0xFF4FA081),
            borderRadius: BorderRadius.circular(40),
          ),
          child: isFrontPage ? buildFrontPage() : buildBackPage(),
        ),
      ),
    );
  }

  // --- FRONT PAGE UI ---
  Widget buildFrontPage() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Spacer(flex: 2),
        // Profile Image Circle
        const CircleAvatar(
          radius: 60,
          backgroundColor: Colors.black,
          backgroundImage: NetworkImage('https://github.com/Nadzz677.png'),
        ),
        const SizedBox(height: 20),
        const Text(
          'NADZHA',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 40),
        // Information Rows
        infoField(Icons.phone, '0128528553'),
        const SizedBox(height: 15),
        infoField(Icons.email, 'nadzhaa254@gmail.com'),
        const SizedBox(height: 15),
        infoField(Icons.location_on, 'Perak, Malaysia'),
        const Spacer(flex: 2),
        // Navigation Button
        GestureDetector(
          onTap: togglePage,
          child: const Text(
            'Tap Here!',
            style: TextStyle(
              fontSize: 22,
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(height: 30),
      ],
    );
  }

  // --- BACK PAGE UI ---
  Widget buildBackPage() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Spacer(flex: 2),
        const Text(
          'Scan me!',
          style: TextStyle(
            fontSize: 24,
            color: Colors.black,
            fontWeight: FontWeight.w400,
          ),
        ),
        const SizedBox(height: 30),
        // Static QR Icon
        const Icon(
          Icons.qr_code_2_rounded,
          size: 140,
          color: Colors.black,
        ),
        const SizedBox(height: 30),
        // Github logo icon
        Image.network(
          'https://cdn-icons-png.flaticon.com/512/25/25231.png',
          height: 50,
          width: 50,
        ),
        const SizedBox(height: 15),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 30),
          child: Text(
            'https://github.com/Nadzz677/namecard.git',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 15,
              color: Colors.black,
            ),
          ),
        ),
        const Spacer(flex: 2),
        // Navigation Button
        GestureDetector(
          onTap: togglePage,
          child: const Text(
            'Back',
            style: TextStyle(
              fontSize: 22,
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(height: 30),
      ],
    );
  }


  Widget infoField(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: Row(
        children: [
          Icon(icon, color: Colors.black, size: 30),
          const SizedBox(width: 15),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 15),
              decoration: BoxDecoration(

                color: Colors.white.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Text(
                text,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}