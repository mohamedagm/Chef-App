import 'dart:io';

import 'package:chef_app/features/profile/presentation/widgets/profile_image_picker.dart';
import 'package:flutter/material.dart';

class ProfileViewBody extends StatefulWidget {
  const ProfileViewBody({super.key});

  @override
  State<ProfileViewBody> createState() => _ProfileViewBodyState();
}

class _ProfileViewBodyState extends State<ProfileViewBody> {
  File? image;
  List<IconData> icons = [
    Icons.person_outline,
    Icons.visibility_outlined,
    Icons.settings_outlined,
    Icons.logout_outlined,
  ];
  List<String> words = ['Edit Profile', 'Password', 'Settings', 'Logout'];
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: Column(
          spacing: 10,
          children: [
            ProfileImagePicker(
              onImagePicked: (file) {
                image = file;
              },
            ),
            Text(
              'Name',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
            ),
            Text(
              'Email@gmail.com',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            Column(
              children: List.generate(4, (index) {
                return GestureDetector(
                  onTap: () {
                    // Navigator.push(context, MaterialPageRoute(builder: (context) => profleview<-,));
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      spacing: 10,
                      children: [
                        Icon(icons[index], size: 32),
                        Text(
                          words[index],
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 17,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
