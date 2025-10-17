// lib/main.dart

import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart'; 
import 'firebase_options.dart'; // ไฟล์ที่คุณสร้างโดย FlutterFire CLI

void main() async {
  // 1. จำเป็นต้องเรียกใช้ก่อนการทำงานของ Firebase
  WidgetsFlutterBinding.ensureInitialized(); 

  // 2. เริ่มต้น Firebase 
  try {
    // ➡️ ใช้ DefaultFirebaseOptions.currentPlatform เพื่อดึงค่าคอนฟิก Android
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform, 
    );
    print("✅ Firebase initialized successfully!"); 
  } catch (e) {
    print("❌ Failed to initialize Firebase: $e");
  }

  runApp(const MyApp());
}

// โค้ดส่วนที่เหลือสำหรับ Widget ของแอปพลิเคชันของคุณ
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Firebase Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Firebase Connection Test'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: const Center(
        child: Text(
          'Firebase Connection is Ready!',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}