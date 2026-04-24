import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:restaurant_app/core/constant/app_colors.dart';
import 'package:restaurant_app/core/network/api_error.dart';
import 'package:restaurant_app/features/auth/data/auth_repo.dart';
import 'package:restaurant_app/features/auth/view/login_view.dart';
import 'package:restaurant_app/root.dart';
import 'package:restaurant_app/shared/cusatom_snackbar.dart';
import 'package:restaurant_app/shared/custom_button.dart';
import 'package:restaurant_app/shared/custom_text.dart';
import 'package:restaurant_app/shared/custom_textfilled.dart';

class SignupView extends StatefulWidget {
  const SignupView({super.key});

  @override
  State<SignupView> createState() => _SignupViewState();
}

class _SignupViewState extends State<SignupView> {
  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController namecontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  TextEditingController confirmcontroller = TextEditingController();
  bool isloading = false;

  AuthRepo _authRepo = AuthRepo();
  Future<void> signup() async {
    if (formkey.currentState!.validate()) {
      setState(()=>isloading = true);
      
      try {
        final user = await _authRepo.signup(
          namecontroller.text.trim(),
          emailcontroller.text.trim(),
          passwordcontroller.text.trim(),
        );
        if (user != null) {
          Navigator.push(context, MaterialPageRoute(builder: (c) => Root()));
        }
        setState(()=>isloading = false);
      } catch (e) {
        setState(()=>isloading = false);
        String errmsg = 'register is wrong';
        if (e is ApiError) {
          errmsg = e.messages;
        }
        ScaffoldMessenger.of(context).showSnackBar(customsnachbar(errmsg));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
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
                    Gap(5),
                    CustomText(
                      text: 'welcome to our food app',
                      color: AppColors().primary,
                      fontsize: 16,
                      weight: FontWeight.w500,
                    ),
                    Gap(70),
      
                    SingleChildScrollView(
                      child: Container(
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
                                controller: namecontroller,
                                hint: 'Name',
                                ispassword: false,
                                color: AppColors().primary,
                                textcolor: Colors.white,
                              ),
                              Gap(15),
                              CustomTextfilled(
                                controller: emailcontroller,
                                hint: 'Email Address',
                                ispassword: false,
                                color: AppColors().primary,
                                textcolor: Colors.white,
                              ),
                              Gap(15),
                              CustomTextfilled(
                                hint: 'Password',
                                ispassword: true,
      
                                controller: passwordcontroller,
                                color: AppColors().primary,
                                textcolor: Colors.white,
                              ),
      
                              Gap(30),
      isloading? CupertinoActivityIndicator(color: Colors.white,) :CustomButton(
                                text: 'Signup',
                                color: Colors.white,
                                textcolor: AppColors().primary,
                                onTap: signup,
                              ),
      
                              Gap(10),
                              CustomButton(
                                text: 'Go To Login',
                                color: AppColors().primary,
                                textcolor: Colors.white,
                                onTap: () {
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                      builder: (c) {
                                        return LoginView();
                                      },
                                    ),
                                  );
                                },
                              ),
                              Gap(278),
                            ],
                          ),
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
