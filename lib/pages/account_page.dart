import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/theme_controller.dart';

class AccountPage extends StatelessWidget {
  final ThemeController themeController = Get.find<ThemeController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Account"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ==== Profile Header ====
          ListTile(
            leading: const CircleAvatar(
              radius: 28,
              backgroundImage: AssetImage("assets/images/profile.png"), // ganti sesuai asset
            ),
            title: const Text(
              "Alfred Daniel",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            subtitle: const Text("Product/UI Designer"),
            trailing: const Icon(Icons.arrow_forward_ios, size: 18),
            onTap: () {
              // pindah ke halaman profile detail
            },
          ),
          const SizedBox(height: 20),

          // ==== Other Settings ====
          const Text("Other settings",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),

          ListTile(
            leading: const Icon(Icons.person),
            title: const Text("Profile details"),
            trailing: const Icon(Icons.arrow_forward_ios, size: 18),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.lock),
            title: const Text("Password"),
            trailing: const Icon(Icons.arrow_forward_ios, size: 18),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.notifications),
            title: const Text("Notifications"),
            trailing: const Icon(Icons.arrow_forward_ios, size: 18),
            onTap: () {},
          ),

          // ==== Dark Mode Switch ====
          Obx(() => SwitchListTile(
                secondary: const Icon(Icons.dark_mode),
                title: const Text("Dark mode"),
                value: themeController.isDarkMode.value,
                onChanged: (val) => themeController.toggleTheme(),
              )),

          const SizedBox(height: 20),

          // ==== About ====
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text("About application"),
            trailing: const Icon(Icons.arrow_forward_ios, size: 18),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.help_outline),
            title: const Text("Help/FAQ"),
            trailing: const Icon(Icons.arrow_forward_ios, size: 18),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.delete, color: Colors.red),
            title: const Text(
              "Deactivate my account",
              style: TextStyle(color: Colors.red),
            ),
            onTap: () {
              // show dialog konfirmasi
            },
          ),
        ],
      ),
    );
  }
}
