import 'package:flutter/material.dart';
import 'package:fodoora_app/feature/auth/widget/login_form.dart';
import 'package:fodoora_app/feature/auth/widget/signup_form.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            child: Image.asset(
              'assets/g60.png',
              width: 450,
              height: 290,
              fit: BoxFit.cover,
            ),
          ),

          Positioned(
            top: 0,
            left: 0,
            child: Opacity(
              opacity: 0.5,
              child: Image.asset(
                'assets/Mask group.png',
                width: 450,
                height: 290,
                fit: BoxFit.cover,
              ),
            ),
          ),

          Positioned(
            top: 89,
            left: 92,
            child: Image.asset(
              'assets/logo.png',
              width: 140,
              height: 25,
              fit: BoxFit.cover,
            ),
          ),

          Positioned(
            bottom: 0,
            right: 0,
            child: Image.asset(
              'assets/Vegitables.png',
              width: 350,
              height: 200,
              fit: BoxFit.cover,
            ),
          ),

          Center(
            child: Container(
              height: 550,
              width: 363,
              child: Card(
                color: Colors.white,
                elevation: 10,
                margin: const EdgeInsets.all(24),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 16),

                    Container(
                      width: 258,
                      height: 28,
                      decoration: BoxDecoration(
                        color: Color(0xFFFFFFFF),
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(
                          color: const Color(0xFFEAEAEA),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  _tabController.animateTo(0);
                                });
                              },
                              child: Container(
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: _tabController.index == 0
                                      ? Color(0xFFFF0036)
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                child: Text(
                                  'Login',
                                  style: TextStyle(
                                    color: _tabController.index == 0
                                        ? Colors.white
                                        : Color(0xFFFF0036),
                                    fontWeight: _tabController.index == 1
                                        ? FontWeight.w600
                                        : FontWeight.w400,
                                  ),
                                ),
                              ),
                            ),
                          ),

                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  _tabController.animateTo(1);
                                });
                              },
                              child: Container(
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: _tabController.index == 1
                                      ? Color(0xFFFF0036)
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                child: Text(
                                  'Sign Up',
                                  style: TextStyle(
                                    color: _tabController.index == 1
                                        ? Colors.white
                                        : Color(0xFFFF0036),
                                    fontWeight: _tabController.index == 1
                                        ? FontWeight.w600
                                        : FontWeight.w400,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    Expanded(
                      child: TabBarView(
                        controller: _tabController,
                        children: [LoginForm(), SignUpForm()],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
