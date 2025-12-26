import 'package:eventup/screens/AuthScreen/get_started_screen.dart';
import 'package:eventup/services/authentication_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  final AuthenticationService _authService = AuthenticationService();

  bool isSigningOut = false;

  Future<void> _signOut() async {
    setState(() {
      isSigningOut = true;
    });

    await _authService.logout();

    setState(() {
      isSigningOut = false;
    });

    // Navigator.pushNamedAndRemoveUntil(
    //   context,
    //   '/getstartedscreen',
    //   (route) => false,
    // );

    Get.offAll(() => const GetStartedScreen());
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            title: const Text('Settings'),
            centerTitle: true,
            backgroundColor: Colors.white,
            scrolledUnderElevation: 0,
          ),

          body: ListView(
            padding: const EdgeInsets.all(12),
            children: [
              _sectionTitle("Preferences"),
              _settingsTile(Icons.notifications_outlined, "Push notifications"),
              _settingsTile(Icons.language_outlined, "Language"),
              _settingsTile(Icons.dark_mode_outlined, "Dark mode"),

              _sectionTitle("Account Settings"),
              _settingsTile(Icons.account_circle_outlined, "Edit Profile"),
              _settingsTile(Icons.link_outlined, "Link Account"),

              _sectionTitle("Support Options"),
              _settingsTile(Icons.info_outline, "About Eventup"),
              _settingsTile(Icons.lock_outline, "Privacy Policy"),
              _settingsTile(Icons.help_outline, "Get Help"),

              InkWell(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: const Text('Confirm signout?'),
                      content: const Text('Are you sure you want to Signout?'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('No'),
                        ),
                        TextButton(
                          onPressed: () async {
                            Navigator.pop(context); // close dialog
                            await _signOut();
                          },
                          child: const Text('Yes'),
                        ),
                      ],
                    ),
                  );
                },
                child: _settingsTile(Icons.logout, "Signout"),
              ),
            ],
          ),
        ),

        if (isSigningOut) const Center(child: CircularProgressIndicator()),
      ],
    );
  }

  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 10, bottom: 8),
      child: Text(
        text,
        style: const TextStyle(color: Colors.grey, fontSize: 16),
      ),
    );
  }

  Widget _settingsTile(IconData icon, String title) {
    return Container(
      height: 55,
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: Colors.grey.shade50,
      ),
      child: Row(
        children: [
          const SizedBox(width: 12),
          Icon(icon, color: Colors.grey),
          const SizedBox(width: 20),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
