import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:taskup/widgets/user_image_picker.dart';

final _firebaseAuth = FirebaseAuth.instance;
final _firebaseStorage = FirebaseStorage.instance;
final _firebaseFireStore = FirebaseFirestore.instance;

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() {
    return _LoginScreenState();
  }
}

class _LoginScreenState extends State<LoginScreen> {
  bool isLogin = false;
  bool isAuthenticating = false;
  final formKey = GlobalKey<FormState>();

  String _email = '';
  String _password = '';
  String _username = '';
  String _fileName = '';
  Uint8List? _selectedImage;

  void _submitForm() async {
    bool isFormValid = formKey.currentState!.validate();

    if (!isFormValid) {
      return;
    }

    if (_selectedImage == null && !isLogin) {
      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please upload an image!')),
      );

      return;
    }

    formKey.currentState!.save();

    try {
      if (isLogin) {
        //Login
        final userCredentials = await _firebaseAuth.signInWithEmailAndPassword(
          email: _email,
          password: _password,
        );
      } else {
        //Register new user
        final userCredentials = await _firebaseAuth
            .createUserWithEmailAndPassword(email: _email, password: _password);

        String userId = userCredentials.user!.uid;
        String username = _username;
        String fileName = _fileName;
        Timestamp timeStamp = Timestamp.now();
        int score = 0;
        Uint8List image = _selectedImage!;

        final storageRef = _firebaseStorage
            .ref()
            .child('user_images')
            .child('$userId.jpg');

        await storageRef.putData(_selectedImage!);

        final imageUrl = await storageRef.getDownloadURL();

        await _firebaseFireStore.collection('users').doc(userId).set({
          'userName': username,
          'fileName': fileName,
          'createdAt': timeStamp,
          'points': score,
          'imageUrl': imageUrl,
        });
      }
    } on FirebaseAuthException catch (error) {
      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(error.message ?? 'Auth failed'),
        ),
      );
      setState(() {
        isAuthenticating = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          width: 500,
          height: 500,
          color: Colors.redAccent,
          child: Card(
            margin: EdgeInsets.all(20),
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (!isLogin)
                    UserImagePicker(
                      onPickImage: (pickedImage, fileName) {
                        _selectedImage = pickedImage;
                        _fileName = fileName;
                      },
                    ),
                  TextFormField(
                    decoration: InputDecoration(labelText: 'Email'),
                    validator: (value) {
                      if (value == null ||
                          value.trim().isEmpty ||
                          !value.contains('@')) {
                        return 'Enter a valid email';
                      }

                      return null;
                    },
                    onSaved: (newEmail) {
                      _email = newEmail!;
                    },
                  ),

                  SizedBox(
                    height: 16,
                  ),

                  if (!isLogin)
                    TextFormField(
                      decoration: InputDecoration(labelText: 'username'),
                      validator: (value) {
                        if (value == null || value.trim().length < 4) {
                          return 'Username must be at least 4 characters long!';
                        }

                        return null;
                      },
                      onSaved: (newusername) {
                        _username = newusername!;
                      },
                    ),

                  SizedBox(
                    height: 16,
                  ),

                  TextFormField(
                    decoration: InputDecoration(labelText: 'Password'),

                    validator: (value) {
                      if (value == null || value.trim().length < 6) {
                        return 'Password must be at least 6 characters long!';
                      }

                      return null;
                    },
                    onSaved: (newpwd) {
                      _password = newpwd!;
                    },
                  ),

                  SizedBox(
                    height: 16,
                  ),

                  ElevatedButton(
                    onPressed: _submitForm,
                    child: Text(isLogin ? 'Login' : 'Register'),
                  ),

                  SizedBox(
                    height: 16,
                  ),

                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        isLogin = !isLogin;
                      });
                    },
                    child: Text(
                      isLogin
                          ? 'Create an account'
                          : 'I already have an account',
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
