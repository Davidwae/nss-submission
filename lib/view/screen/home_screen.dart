import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  final ImagePicker _picker = ImagePicker();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Employee"),),
      body: Column(
        children: [
          TextField(
             decoration: InputDecoration(
               labelText: "Nomor Polisi",
             ),
          ),
          ElevatedButton.icon(
            onPressed: () => _pickImage(ImageSource.camera),
            icon: const Icon(Icons.camera_alt),
            label: const Text("Depan"),
          ),
          ElevatedButton.icon(
            onPressed: () => _pickImage(ImageSource.camera),
            icon: const Icon(Icons.camera_alt),
            label: const Text("Belakang"),
          ),
          ElevatedButton.icon(
            onPressed: () => _pickImage(ImageSource.camera),
            icon: const Icon(Icons.camera_alt),
            label: const Text("Kiri"),
          ),
          ElevatedButton.icon(
            onPressed: () => _pickImage(ImageSource.camera),
            icon: const Icon(Icons.camera_alt),
            label: const Text("Kanan"),
          ),
          TextFormField(
            decoration: InputDecoration(
              labelText: "Kondisi Eksterior",
            ),

          ),
          TextFormField(
            decoration: InputDecoration(
              labelText: "Kilometer",
            ),
          ),
          ElevatedButton.icon(
            onPressed: () => _pickImage(ImageSource.camera),
            icon: const Icon(Icons.camera_alt),
            label: const Text("Ambil Foto"),
          ),
        ],
      ),
    );
  }

  void _pickImage(ImageSource camera) {
    _picker.pickImage(source: camera);
  }

}