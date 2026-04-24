import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:image_picker/image_picker.dart';
import 'package:restaurant_app/core/constant/app_colors.dart';
import 'package:restaurant_app/core/network/api_error.dart';
import 'package:restaurant_app/features/auth/data/auth_repo.dart';
import 'package:restaurant_app/features/auth/data/user_model.dart';
import 'package:restaurant_app/features/auth/view/login_view.dart';
import 'package:restaurant_app/features/auth/widgets/profile_textfiled.dart';
import 'package:restaurant_app/shared/cusatom_snackbar.dart';
import 'package:restaurant_app/shared/custom_button.dart';
import 'package:restaurant_app/shared/custom_text.dart';
import 'package:skeletonizer/skeletonizer.dart';






class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  bool selectedMethod = false;
  final TextEditingController _name = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _address = TextEditingController();
  final TextEditingController _visa = TextEditingController();
  AuthRepo authRepo = AuthRepo();
  UserModel? userModel;
  String? selectedimage;
  bool isloading = false;
  bool _isGuest = false;


Future<void> autoLogin() async {
    final user = await authRepo.autoLogin();
 if (!mounted) return;
    setState(() => _isGuest = authRepo.isGuest);

    if (user != null) setState(() => userModel = user);
  }

  Future<void> pickedimage() async {
    final pickedimage = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );
    if (pickedimage != null) {
      setState(() {
        selectedimage = pickedimage.path;
      });
    }
  }



  Future<void> getProfileData() async {
    try {
      final user = await authRepo.getProfileData();
      if (!mounted) return;
      setState(() {
        userModel = user;
      });
    } catch (e) {
      String errmsg = 'Profile is wrong';
      if (e is ApiError) {
        errmsg = e.messages;
      }
      ScaffoldMessenger.of(context).showSnackBar(customsnachbar(errmsg));
    }
  }



  Future<void> updateProfileData() async {
    try {
      if (!mounted) return;
      setState(() => isloading = true);

      final user = await authRepo.updateProfileData(
        name: _name.text.trim(),
        email: _email.text.trim(),
        address: _address.text.trim(),
        visa: _visa.text.trim(),
        imagePath: selectedimage,
      );

      setState(() {
        isloading = false;
        userModel = user;
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(customsnachbar('Successfully'));
      });

      await getProfileData();
    } catch (e) {
      setState(() => isloading = false);
      String errmsg = 'Profile is wrong';
      if (e is ApiError) {
        errmsg = e.messages;
      }
      // ScaffoldMessenger.of(context).showSnackBar(customsnachbar(errmsg));
    }
  }



  Future<void> logout() async {
    await authRepo.logout();
    await Navigator.pushReplacement(context, MaterialPageRoute(builder: (c) => LoginView()),
    );
  }



  @override
  void initState() {
    autoLogin();
    _loadProfileData();

    super.initState();
  }


  Future<void> _loadProfileData() async {
    await getProfileData();
    setState(() {
      _name.text = userModel?.name ?? 'mostafa';
      _email.text = userModel?.email ?? 'mostafa@gmail.com';
      _address.text = userModel?.address ?? 'Damnhour, Egypt';
    });
  }



  @override
  Widget build(BuildContext context) {
    if (!_isGuest) {
      return RefreshIndicator(
        color: AppColors().primary,
        onRefresh: () async {
          await getProfileData();
        },
        child: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: Scaffold(
            backgroundColor: AppColors().primary,
            appBar: AppBar(
              backgroundColor: AppColors().primary,
              actions: [
                Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: Icon(Icons.settings, color: Colors.white, size: 25),
                ),
              ],
              leading: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Icon(Icons.arrow_back, color: Colors.white),
              ),
            ),
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: SingleChildScrollView(
                child: Skeletonizer(
                  enabled: userModel == null,
                  child: Column(
                    children: [
                      Gap(10),

                      Container(
                        width: 120,
                        height: 120,

                        decoration: BoxDecoration(
                          color: Colors.grey.shade600,
                          shape: BoxShape.circle,
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: selectedimage != null
                            ? Image.file(
                                File(selectedimage!),
                                fit: BoxFit.cover,
                              )
                            : (userModel?.image != null &&
                                  userModel!.image!.isNotEmpty)
                            ? Image.network(
                                userModel!.image!,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    Icon(Icons.person),
                              )
                            : Icon(Icons.person),
                      ),
                      Gap(15),
                      CustomButton(
                        text: 'uploud image',
                        color: AppColors().primary,
                        height: 50,
                        textcolor: Colors.white,
                        width: 175,
                        radius: 50,
                        onTap: pickedimage,
                      ),

                      Gap(25),
                      ProfileTextfiled(controller: _name, text: 'Name'),
                      Gap(15),
                      ProfileTextfiled(controller: _email, text: 'Email'),
                      Gap(15),
                      ProfileTextfiled(controller: _address, text: 'Address'),
                      Gap(15),
                      Divider(),
                      Gap(15),
                      (userModel?.visa?.isEmpty ?? true)
                          ? ProfileTextfiled(
                              controller: _visa,
                              text: 'Add Visa Card',
                              keybourdtype: TextInputType.number,
                            )
                          : ListTile(
                              onTap: () {},
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.circular(8),
                              ),
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 10,
                              ),
                              tileColor: Colors.white,
                              leading: Image.asset(
                                'assets/images/visaa.png',
                                color: Colors.blue.shade800,
                                height: 80,
                                width: 80,
                              ),
                              title: CustomText(
                                text: 'Debit Card',
                                color: Colors.black,
                              ),
                              subtitle: CustomText(
                                text: userModel!.visa!.toString(),
                                color: Colors.black,
                              ),
                              trailing: CustomText(
                                text: 'Default',
                                color: Colors.black,
                                fontsize: 17,
                              ),
                            ),
                      Gap(300),
                    ],
                  ),
                ),
              ),
            ),

            bottomSheet: Container(
              height: 100,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 10,
                    ),
                    child: isloading
                        ? CupertinoActivityIndicator(color: AppColors().primary)
                        : GestureDetector(
                            onTap: updateProfileData,
                            child: Container(
                              height: 55,
                              decoration: BoxDecoration(
                                color: AppColors().primary,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Center(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 15.0,
                                  ),
                                  child: Row(
                                    children: [
                                      CustomText(
                                        text: 'Edit Profile',
                                        color: Colors.white,
                                      ),
                                      Icon(
                                        CupertinoIcons.pencil,
                                        color: Colors.white,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                  ),



                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 10,
                    ),
                    child: GestureDetector(
                      onTap: logout,
                      child: Container(
                        height: 55,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: AppColors().primary),
                        ),
                        child: Center(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 15.0,
                            ),
                            child: Row(
                              children: [
                                CustomText(
                                  text: 'Logout ',
                                  color: AppColors().primary,
                                  weight: FontWeight.bold,
                                ),
                  
                                Icon(Icons.logout, color: AppColors().primary),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    } else if (_isGuest) {
      return Skeletonizer(
        enabled: userModel!=null,
        child: Scaffold(
          body: Center(child: Text('guest mode'),),
        ),
      );
    }
    return SizedBox();
  }
}
