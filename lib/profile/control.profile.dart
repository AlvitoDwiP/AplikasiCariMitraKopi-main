import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:image_picker/image_picker.dart';
import 'package:server_coba/auth/auth.service.dart';
import 'package:server_coba/ontab/Aboutme.view.dart';
import 'package:server_coba/utils/global.color.dart';
import 'package:server_coba/view/login.view.dart';

class EditProfile extends StatefulWidget {
  const EditProfile({Key? key});

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  Uint8List? _imageBytes;
  late FirebaseAuth _firebaseAuth;
  final GoogleAuth _googleAuth = GoogleAuth();
  User? _currentUser;

  @override
  void initState() {
    _firebaseAuth = FirebaseAuth.instance;
    _currentUser = _firebaseAuth.currentUser;
    super.initState();
  }

  Future<void> getImage(ImageSource camera) async {
    final image = await ImagePicker().pickImage(source: camera);
    if (image == null) return;
    final imageBytes = await image.readAsBytes();

    setState(() {
      _imageBytes = imageBytes;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: GlobalColors.button,
        title: const Text("Edit Profile"),
        leading: IconButton(
          icon: const Icon(Icons.logout_rounded, color: Colors.white),
          onPressed: () async {
            await _googleAuth.logout();
            if (!mounted) {
              return;
            }
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const LoginView()),
            );
          },
        ),
      ),
      body: Container(
        padding: const EdgeInsets.only(left: 15, top: 20, right: 15),
        child: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
          },
          child: ListView(
            children: [
              Center(
                child: Stack(
                  children: [
                    Container(
                      width: 130,
                      height: 130,
                      decoration: BoxDecoration(
                        border: Border.all(width: 4, color: Colors.white),
                        boxShadow: [
                          BoxShadow(
                            spreadRadius: 2,
                            blurRadius: 10,
                            color: Colors.black.withValues(alpha: 0.1),
                          ),
                        ],
                        shape: BoxShape.circle,
                        image: _imageBytes != null
                            ? DecorationImage(
                                image: MemoryImage(_imageBytes!),
                                fit: BoxFit.fill,
                              )
                            : _currentUser != null &&
                                  _currentUser!.photoURL != null
                            ? DecorationImage(
                                image: NetworkImage(_currentUser!.photoURL!),
                                fit: BoxFit.fill,
                              )
                            : null,
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: InkWell(
                        onTap: () {},
                        child: Container(
                          width: 35,
                          height: 35,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100),
                            color: GlobalColors.button,
                          ),
                          child: IconButton(
                            onPressed: () => getImage(ImageSource.camera),
                            icon: const Icon(
                              Icons.camera_alt,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              buildTextField(
                "Username",
                _currentUser?.displayName ?? "",
                false,
              ),
              buildTextField("Email", _currentUser?.email ?? "", false),
              // buildTextField("No HP", _currentUser?.phoneNumber ?? "",
              //     false), // Tambahkan fungsi ini sesuai kebutuhan
              // buildTextField("Password", "",
              //     true), // Tambahkan fungsi ini sesuai kebutuhan
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 15,
                    ),
                    backgroundColor: GlobalColors.button,
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => AboutMe()),
                    );
                  },
                  child: const Text("Tentang Kami"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildTextField(
    String labelText,
    String placeholder,
    bool isPasswordTextField,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(bottom: 8),
            child: Text(
              labelText,
              style: const TextStyle(
                // color: Colors.grey,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 1),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              // color: Colors.grey[200],
            ),
            child: TextField(
              obscureText: isPasswordTextField,
              decoration: InputDecoration(
                border: InputBorder.none,
                suffixIcon: isPasswordTextField
                    ? IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.remove_red_eye,
                          color: Colors.grey,
                        ),
                      )
                    : null,
                contentPadding: const EdgeInsets.only(bottom: 5),
                hintText: placeholder,
                hintStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
