import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'widgets/button/primary_button.dart';
import 'widgets/card/info_card.dart';
import 'widgets/input/custom_text_field.dart';
import 'widgets/texts/title_text.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Custom UI Demo',
      theme: AppTheme.lightTheme,
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Custom UI")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const TitleText(text: "Custom Widgets Working!"),
            const SizedBox(height: 20),

            PrimaryButton(
              text: "Click Me",
              onPressed: () {
                print("Button Pressed");
              },
            ),
            const SizedBox(height: 20),

            const InfoCard(
              title: "Profile",
              subtitle: "Tap to open",
              icon: Icons.person,
            ),
            const SizedBox(height: 20),

            CustomTextField(
              hint: "Enter your name",
              controller: TextEditingController(),
            ),
          ],
        ),
      ),
    );
  }
}
