import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../screens/login_screen.dart';

class LoginSuggestionCard extends StatefulWidget {
  const LoginSuggestionCard({super.key});

  @override
  State<LoginSuggestionCard> createState() => _LoginSuggestionCardState();
}

class _LoginSuggestionCardState extends State<LoginSuggestionCard> {
  bool isClosed = false;

  @override
  Widget build(BuildContext context) {
    if (isClosed) {
      return const SizedBox.shrink();
    }

    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        final user = snapshot.data;

        if (user != null) {
          return const SizedBox.shrink();
        }

        return Container(
          margin: const EdgeInsets.only(top: 16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFFD7E8FF)),
            boxShadow: const [
              BoxShadow(
                color: Color(0x12000000),
                blurRadius: 12,
                offset: Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            children: [
              const Icon(
                Icons.info_outline,
                color: Color(0xFF0F6BFF),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Text(
                  'سجل الدخول لحفظ الكتب المفضلة الخاصة بك.',
                  textAlign: TextAlign.start,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    height: 1.5,
                  ),
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const LoginScreen(),
                    ),
                  );
                },
                child: const Text('تسجيل الدخول'),
              ),
              IconButton(
                onPressed: () {
                  setState(() => isClosed = true);
                },
                icon: const Icon(Icons.close),
              ),
            ],
          ),
        );
      },
    );
  }
}