import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:restaurant_app/core/constant/app_colors.dart';
import 'package:restaurant_app/features/auth/data/auth_repo.dart';
import 'package:restaurant_app/features/auth/view/login_view.dart';
import 'package:restaurant_app/root.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView>
    with SingleTickerProviderStateMixin {
  AuthRepo authRepo = AuthRepo();
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  Future<void> checkLogin() async {
    if (authRepo.currentUser!=null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => Root()),
      );
    } else if (authRepo.isGuest) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => Root()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => LoginView()),
      );
    }
  }

  @override
  void initState() {
    super.initState();

    // Animation Controller
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    );

    // Fade animation
    _fadeAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));

    // Slide animation (from bottom)
    _slideAnimation = Tween<Offset>(
      begin: Offset(0, 0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    // Start animation
    _controller.forward();

    // Navigate after 3 seconds
    Future.delayed(Duration(seconds: 3),checkLogin);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors().primary,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Gap(280),

          // Fade animation
          FadeTransition(
            opacity: _fadeAnimation,
            child: Image.asset('assets/images/Hungry_.png'),
          ),

          Spacer(),

          // Slide animation
          SlideTransition(
            position: _slideAnimation,
            child: Image.asset('assets/images/burger.png'),
          ),
        ],
      ),
    );
  }
}

// class _SplashViewState extends State<SplashView> {
//   @override
//   void initState() {
//     Future.delayed(
//       Duration(seconds: 3),
//       () => Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (e) {
//             return Root();
//           },
//         ),
//       ),
//     );
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors().primary,
//       body: Column(
//         mainAxisAlignment: MainAxisAlignment.end,
//         children: [
//           Gap(280),
//           Image.asset('assets/images/Hungry_.png'),
//           Spacer(),
//           Image.asset('assets/images/burger.png'),
//         ],
//       ),
//     );
//   }
// }
