import 'package:flutter/material.dart';
import 'package:safety_app/shared/widgets/custom_input.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  TextEditingController nameController = TextEditingController(
    text: "Samwell Tarly",
  );
  TextEditingController emailController = TextEditingController(
    text: "samwell.tarly001@gmail.com",
  );
  TextEditingController phoneController = TextEditingController(
    text: "2348113213391",
  );

  bool _isEnabled = false;

  void setEditMode(bool enabled) {
    setState(() {
      _isEnabled = enabled;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(left: 24, right: 24, top: 48),
        child: Column(
          spacing: 24,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Your Profile",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                    fontSize: 24,
                  ),
                ),
                IconButton(
                  onPressed: () {
                    setEditMode(true);
                  },
                  icon: Icon(Icons.edit),
                ),
              ],
            ),
            CircleAvatar(radius: 60),
            CustomInput(
              icon: Icons.person,
              isEnabled: _isEnabled,
              label: "Full Name",
              controller: nameController,
            ),
            CustomInput(
              icon: Icons.email,
              isEnabled: _isEnabled,
              label: "Email",
              controller: emailController,
            ),
            CustomInput(
              icon: Icons.phone,
              isEnabled: _isEnabled,
              label: "Phone Number",
              controller: phoneController,
              keyboardType: TextInputType.phone,
            ),
            if (_isEnabled)
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(),
                  padding: EdgeInsets.symmetric(horizontal: 48, vertical: 16),
                ),
                onPressed: () {
                  setEditMode(false);
                },

                child: Text("Save", style: TextStyle(fontSize: 18)),
              ),
          ],
        ),
      ),
    );
  }
}
