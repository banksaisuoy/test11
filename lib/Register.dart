import 'package:flutter/material.dart';
import 'package:test11/profile.dart';
import 'package:test11/widgets.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({Key? key}) : super(key: key);

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  final formKey = GlobalKey<FormState>();
  Profile profile = Profile(email: '', password: '');
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          "สร้างบัญชีผู้ใช้",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: BackgroundWrapper(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
            child: GlassCard(
              padding: 32.0,
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Center(
                      child: Text(
                        "Join Us",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),
                    StyledTextField(
                      label: "E-mail",
                      icon: Icons.email_rounded,
                      keyboardType: TextInputType.emailAddress,
                      onSaved: (email) {
                        profile.email = email ?? '';
                      },
                    ),
                    const SizedBox(height: 24),
                    StyledTextField(
                      label: "Password",
                      icon: Icons.lock_rounded,
                      obscureText: true,
                      onSaved: (password) {
                        profile.password = password ?? '';
                      },
                    ),
                    const SizedBox(height: 40),
                    PrimaryButton(
                      text: "ลงทะเบียน",
                      icon: Icons.app_registration_rounded,
                      onPressed: () {
                        formKey.currentState?.save();
                        print("email = ${profile.email} password = ${profile.password}");
                        ScaffoldMessenger.of(context).showSnackBar(
                           const SnackBar(content: Text('Registration successful (Mock)')),
                        );
                        Navigator.pop(context);
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
