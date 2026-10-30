import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:hungry_app/core/constans/app_colors.dart';
import 'package:hungry_app/core/network/api_exceptions.dart';
import 'package:hungry_app/core/utils/pref_healper.dart';
import 'package:hungry_app/features/auth/data/auth_repo.dart';
import 'package:hungry_app/features/auth/data/user_model.dart';
import 'package:hungry_app/features/auth/views/login_in_view.dart';
import 'package:hungry_app/features/auth/widgets/coustom_auth_button.dart';
import 'package:hungry_app/features/auth/widgets/porofile_bottom.dart';
import 'package:hungry_app/features/auth/widgets/profile_text_feild.dart';
import 'package:hungry_app/shared/coustom_snack_bar.dart';
import 'package:hungry_app/shared/coustom_text.dart';
import 'package:image_picker/image_picker.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  final TextEditingController _Name = TextEditingController();
  final TextEditingController _Email = TextEditingController();
  final TextEditingController _Address = TextEditingController();
  UserModel? userModel;
  String? selectedImage;
  AuthRepo authrepo = AuthRepo();
  ////getProfileData
  Future<void> getProfileData() async {
    try {
      final user = await authrepo.getProfileData();

      setState(() {
        userModel = user;

        _Name.text = userModel?.name ?? 'Salah';
        _Email.text = userModel?.email ?? 'salah@gmail.com';
        _Address.text = userModel?.address ?? 'Egy - Cairo';
      });
      await PrefHealper.saveUserId(user!.id.toString());
    } catch (e) {
      String errorMessage = ' Error In Profile';
      if (e is ApiExceptions) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(coustomSnackBar(errorMessage));
      }
    }
  }

  ////pickImage
  Future<void> pickImage() async {
    final pickedImage = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );
    if (pickedImage != null) {
      setState(() {
        selectedImage = pickedImage.path;
      });
    }
    print('SELECTED IMAGE: $selectedImage');
  }

  ////updateProfilData
  Future<void> updateProfilData() async {
    try {
      print('UPDATE IMAGE: $selectedImage');
      print('NAME: ${_Name.text}');
      print('EMAIL: ${_Email.text}');
      print('IMAGE: $selectedImage');
      final user = await authrepo.upadateProfileData(
        _Name.text.trim(),
        _Email.text.trim(),
        selectedImage ?? '',
      );
      await getProfileData();
    } catch (e) {
      String errorMessage = ' Error In Update';
      if (e is ApiExceptions) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(coustomSnackBar(errorMessage));
      }
    }
  }

  ////logOut
  Future<void> logOut() async {
    await authrepo.logOut();
   
    await Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => LoginInView()),
    );
  }

  @override
  void initState() {
    super.initState();
    getProfileData().then((value) {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.only(top: 15.0, left: 15, right: 15),
            child: Skeletonizer(
              enabled: userModel == null,
              child: Column(
                children: [
                  Gap(40),
                  Row(
                    children: [
                      Icon(Icons.arrow_back, size: 35, color: Colors.white),
                      Spacer(),
                      Icon(Icons.settings, size: 20, color: Colors.white),
                    ],
                  ),
                  Container(
                    clipBehavior: Clip.antiAlias,
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: Colors.blueGrey,
                      border: Border.all(width: 5, color: Colors.white),
                    ),
                    child: selectedImage != null && selectedImage!.isNotEmpty
                        ? Image.file(File(selectedImage!), fit: BoxFit.contain)
                        : const Icon(
                            Icons.person,
                            color: Colors.white,
                            size: 70,
                          ),
                  ),
                  Gap(30),
                  CoustomAuthButton(
                    onTap: pickImage,
                    width: 220,
                    colors: Colors.green,
                    text: 'Upload Image',
                    textColor: Colors.white,
                  ),
                  Gap(30),
                  ProfileTextFeild(controller: _Name, labelText: 'Name'),
                  Gap(30),
                  ProfileTextFeild(controller: _Email, labelText: 'Email'),
                  Gap(30),
                  ProfileTextFeild(
                    controller: _Address,
                    labelText: 'Delivery address',
                  ),
                  Gap(30),

                  Divider(endIndent: 50, indent: 50),
                  Gap(20),
                  ListTile(
                    onTap: () {},
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 2,
                    ),
                    tileColor: Colors.amberAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(8),
                    ),
                    title: CoustomText(
                      text: 'Debit card',
                      color: Colors.white,
                      size: 18,
                      fontWeight: FontWeight.w700,
                    ),
                    subtitle: CoustomText(
                      text: userModel?.visa ?? '3566 **** **** 0505',
                      color: Colors.white,
                      size: 18,
                      fontWeight: FontWeight.w700,
                    ),
                    leading: Image.asset('assets/logo/visa.png', height: 80),
                    trailing: Radio<String>(
                      value: 'card',
                      activeColor: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      bottomSheet: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          profileBottom(
            color: AppColors.primary,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                GestureDetector(
                  onTap: updateProfilData,
                  child: CoustomText(
                    text: 'Edit Profile',
                    size: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                Icon(Icons.edit_document, color: Colors.white),
              ],
            ),
          ),
          profileBottom(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => LoginInView()),
            ),
            border: Border.all(color: Colors.black, width: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CoustomText(
                  text: 'Log out',
                  size: 19,
                  fontWeight: FontWeight.w900,
                ),
                Icon(Icons.login_outlined),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
