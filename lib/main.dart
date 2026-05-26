import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tugas Kamera',
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  File? gambar;
  final ImagePicker picker = ImagePicker();

  Future ambilFoto() async {

    final XFile? foto = await picker.pickImage(
      source: ImageSource.camera,
    );

    if (foto != null) {
      setState(() {
        gambar = File(foto.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Aplikasi Kamera Flutter"),
        centerTitle: true,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black),
              ),

              child: gambar == null
                  ? const Center(
                      child: Text(
                        "Belum ada foto",
                      ),
                    )
                  : Image.file(
                      gambar!,
                      fit: BoxFit.cover,
                    ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: ambilFoto,
              child: const Text("Ambil Foto"),
            ),

          ],
        ),
      ),
    );
  }
}