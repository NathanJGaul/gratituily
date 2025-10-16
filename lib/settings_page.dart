import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'theme_provider.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView.builder(
        itemCount: AppThemes.themes.length,
        itemBuilder: (context, index) {
          final theme = AppThemes.themes[index];
          return _ThemeSelectorTile(
            title: theme.name,
            theme: theme,
            isSelected: themeProvider.currentTheme == theme,
            onTap: () => themeProvider.setTheme(theme),
          );
        },
      ),
    );
  }
}

// A reusable widget for displaying a theme option
class _ThemeSelectorTile extends StatelessWidget {
  final String title;
  final ThemeData theme;
  final bool isSelected;
  final VoidCallback onTap;

  const _ThemeSelectorTile({
    required this.title,
    required this.theme,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final currentTheme = Theme.of(context);
    return ListTile(
      title: Text(
        title,
        style: currentTheme.textTheme.bodyLarge,
      ),
      onTap: onTap,
      trailing: isSelected
          ? Icon(
              Icons.check_circle,
              color: theme.colorScheme.secondary,
            )
          : null,
      leading: CircleAvatar(
        backgroundColor: theme.primaryColor,
        child: CircleAvatar(
          radius: 18,
          backgroundColor: theme.scaffoldBackgroundColor,
        ),
      ),
    );
  }
}
