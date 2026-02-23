import 'package:flutter/material.dart';

import '../../../main.dart';
import '../../providers/theme_color_provider.dart';
import '../../theme/theme.dart';
import 'widget/theme_color_button.dart';

class ThemeColorService extends ChangeNotifier {
  ThemeColor _themeColor = currentThemeColor;

  ThemeColorService();

  ThemeColor get themeColor => _themeColor;

  void onThemeColorChange(ThemeColor newThemeColor) {
    if (_themeColor != newThemeColor) {
      _themeColor = newThemeColor;
      notifyListeners();
    }
  }
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: globalThemeColorService,
      builder: (context, child) => Container(
        color: globalThemeColorService.themeColor.backgroundColor,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 16),
            Text(
              "Settings",
              style: AppTextStyles.heading.copyWith(
                color: globalThemeColorService.themeColor.color,
              ),
            ),
      
            SizedBox(height: 50),
      
            Text(
              "Theme",
              style: AppTextStyles.label.copyWith(color: AppColors.textLight),
            ),
      
            SizedBox(height: 10),
      
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: ThemeColor.values
                  .map(
                    (theme) => ThemeColorButton(
                      themeColor: theme,
                      isSelected: theme == globalThemeColorService.themeColor,
                      onTap: (value) => globalThemeColorService.onThemeColorChange(value),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
