import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:restaurant_app/core/constant/app_colors.dart';
import 'package:restaurant_app/core/network/api_error.dart';
import 'package:restaurant_app/features/auth/data/auth_repo.dart';
import 'package:restaurant_app/features/auth/view/signup_view.dart';
import 'package:restaurant_app/root.dart';
import 'package:restaurant_app/shared/cusatom_snackbar.dart';
import 'package:restaurant_app/shared/custom_button.dart';
import 'package:restaurant_app/shared/custom_text.dart';
import 'package:restaurant_app/shared/custom_textfilled.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();

  AuthRepo authRepo = AuthRepo();
  bool isloading = false;
  Future<void> login() async {
    if (formkey.currentState!.validate()) {
      setState(() => isloading = true);

      try {
        final user = await authRepo.login(
          emailcontroller.text.trim(),
          passwordcontroller.text.trim(),
        );
        if (user != null) {
          Navigator.push(context, MaterialPageRoute(builder: (e) => Root()));
        }
        setState(() => isloading = false);
      } catch (e) {
        setState(() => isloading = false);
        String errormsg = 'handled error massage';
        if (e is ApiError) {
          errormsg = e.messages;
        }
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(customsnachbar(errormsg));
      }
    }
  }
@override
  void initState() {
      
    super.initState();
  }
  
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          resizeToAvoidBottomInset: true,
          body: Center(
            child: Form(
              key: formkey,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Gap(100),
                    SvgPicture.asset(
                      'assets/images/Hungry_.svg',
                      color: AppColors().primary,
                    ),
                    Gap(10),
                    CustomText(
                      text: 'Welcome Back, Discover Fast Food',
                      color: AppColors().primary,
                      weight: FontWeight.w500,
                      fontsize: 15,
                    ),
                    Gap(70),
                    Container(
                    
                      decoration: BoxDecoration(
                        color: AppColors().primary,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(30),
                          topRight: Radius.circular(30),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          children: [
                            Gap(40),
                            CustomTextfilled(
                              textcolor: AppColors().primary,
                              controller: emailcontroller,
                              hint: 'Email Address',
                              ispassword: false,
                            ),
                            Gap(20),
                            CustomTextfilled(
                               textcolor: AppColors().primary,
                              hint: 'Password',
                              ispassword: true,
                              controller: passwordcontroller,
                              iconcolor: AppColors().primary,
                            ),
                            Gap(30),
                    
                            isloading ? CupertinoActivityIndicator(
                              color: Colors.white,
                                        )
                                      : CustomButton(
                                          text: 'Login',
                                          color: Colors.white,
                                          textcolor: AppColors().primary,
                                          onTap: login,
                                        ),
                            Gap(15),
                            CustomText(
                              text: "if you don't have accont",
                              color: Colors.white,
                            ),
                            Gap(10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                CustomButton(
                                  text: 'Creat Account ?',
                                  onTap: () {
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                        builder: (c) {
                                          return SignupView();
                                        },
                                      ),
                                    );
                                  },
                                ),
                               
                                GestureDetector(
                                  onTap: () => Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (c) {
                                        return Root();
                                      },
                                    ),
                                  ),
                                  child: CustomButton(
                                    text: ' Guest ? ',
                                    textcolor: AppColors().primary,
                                    color: Colors.white,
                                    width: 120,
                                  ),
                                  
                                ),
                              ],
                            ),
                            Gap(300)
                          ],
                        ),
                      ),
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

