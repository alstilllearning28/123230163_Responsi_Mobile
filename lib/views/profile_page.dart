import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'login_page.dart';

class ProfileController extends GetxController {
  var email = ''.obs;
  var gameCount = 0.obs;

  @override
  void onInit() {
    super.onInit();
    loadUserData();
  }

  void loadUserData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    email.value = prefs.getString('email') ?? 'No Email';

    final box = Hive.box('library');
    gameCount.value = box.length;
  }

  void logout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.clear(); 
    Get.offAll(() => LoginPage()); 
  }
}


class ProfilePage extends StatelessWidget {
  final profileCtrl = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    profileCtrl.loadUserData();

    return Scaffold(
      appBar: AppBar(
        title: Text('Profil'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            SizedBox(height: 40),
            // Ikon Avatar
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.grey[800],
              child: Icon(Icons.person, size: 60, color: Colors.white),
            ),
            SizedBox(height: 40),
            
            // Baris Email
            Obx(() => Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Email:', style: TextStyle(fontSize: 16, color: Colors.grey)),
                Text(profileCtrl.email.value, style: TextStyle(fontSize: 16)),
              ],
            )),
            SizedBox(height: 16),
            Obx(() => Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Games Dimiliki:', style: TextStyle(fontSize: 16, color: Colors.grey)),
                Text('${profileCtrl.gameCount.value}', style: TextStyle(fontSize: 16)),
              ],
            )),
            Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  padding: EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)
                  ),
                ),
                onPressed: () => profileCtrl.logout(),
                child: Text('Logout', style: TextStyle(color: Colors.white, fontSize: 16)),
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}