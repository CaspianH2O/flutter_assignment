import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';

class AnimationScreen extends StatelessWidget {
  const AnimationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    
    return Scaffold(
      appBar: AppBar(title: const Text('Theme Animation')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(seconds: 1),
              curve: Curves.easeInOut,
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                color: themeProvider.isDarkMode 
                    ? Colors.blueGrey[800] 
                    : Colors.blue[200],
                borderRadius: BorderRadius.circular(
                  themeProvider.isDarkMode ? 50 : 10
                ),
              ),
              child: const Icon(Icons.style, size: 60),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: themeProvider.toggleTheme,
              child: Text(
                themeProvider.isDarkMode 
                    ? 'Switch to Light Mode' 
                    : 'Switch to Dark Mode'
              ),
            ),
          ],
        ),
      ),
    );
  }
}