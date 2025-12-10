import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../core/theme/theme_controller.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/localization/localization_controller.dart';
import '../../../notifications/presentation/controllers/notification_controller.dart';

/// Settings view for theme, language, and notification settings
class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final themeController = ThemeController.to;
    final localizationController = LocalizationController.to;
    final notificationController = Get.find<NotificationController>();

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.settings),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Get.back(),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Theme Section
          _buildSectionHeader(context, l10n.theme, Icons.palette_rounded),
          const SizedBox(height: 12),
          _buildThemeSelector(context, themeController, l10n),

          const SizedBox(height: 32),

          // Language Section
          _buildSectionHeader(context, l10n.language, Icons.language_rounded),
          const SizedBox(height: 12),
          _buildLanguageSelector(context, localizationController),

          const SizedBox(height: 32),

          // Notifications Section
          _buildSectionHeader(
            context,
            l10n.notifications,
            Icons.notifications_rounded,
          ),
          const SizedBox(height: 12),
          _buildNotificationSettings(context, notificationController, l10n),

          const SizedBox(height: 16),

          // FCM Token Section
          _buildFcmTokenSection(context, notificationController, theme),

          const SizedBox(height: 32),

          // App Info
          _buildAppInfo(context, theme),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(
    BuildContext context,
    String title,
    IconData icon,
  ) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: theme.colorScheme.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: theme.colorScheme.primary, size: 20),
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildThemeSelector(
    BuildContext context,
    ThemeController controller,
    AppLocalizations l10n,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: Obx(() {
          final currentMode = controller.themeMode;
          return Column(
            children: [
              _buildThemeOption(
                context,
                l10n.lightTheme,
                Icons.light_mode_rounded,
                currentMode == ThemeMode.light,
                () => controller.setLightMode(),
              ),
              _buildThemeOption(
                context,
                l10n.darkTheme,
                Icons.dark_mode_rounded,
                currentMode == ThemeMode.dark,
                () => controller.setDarkMode(),
              ),
              _buildThemeOption(
                context,
                l10n.systemTheme,
                Icons.settings_brightness_rounded,
                currentMode == ThemeMode.system,
                () => controller.setSystemMode(),
              ),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildThemeOption(
    BuildContext context,
    String label,
    IconData icon,
    bool isSelected,
    VoidCallback onTap,
  ) {
    final theme = Theme.of(context);

    return ListTile(
      leading: Icon(icon, color: isSelected ? theme.colorScheme.primary : null),
      title: Text(
        label,
        style: TextStyle(
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          color: isSelected ? theme.colorScheme.primary : null,
        ),
      ),
      trailing: isSelected
          ? Icon(Icons.check_circle_rounded, color: theme.colorScheme.primary)
          : null,
      onTap: onTap,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    );
  }

  Widget _buildLanguageSelector(
    BuildContext context,
    LocalizationController controller,
  ) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: Obx(() {
          final currentLocale = controller.currentLocale;
          return Column(
            children: LocalizationController.supportedLocales.map((locale) {
              final isSelected =
                  currentLocale.languageCode == locale.languageCode;
              final name =
                  LocalizationController.localeNames[locale.languageCode] ??
                  locale.languageCode;

              return ListTile(
                leading: _getLanguageFlag(locale.languageCode),
                title: Text(
                  name,
                  style: TextStyle(
                    fontWeight: isSelected
                        ? FontWeight.w600
                        : FontWeight.normal,
                    color: isSelected ? theme.colorScheme.primary : null,
                  ),
                ),
                trailing: isSelected
                    ? Icon(
                        Icons.check_circle_rounded,
                        color: theme.colorScheme.primary,
                      )
                    : null,
                onTap: () => controller.changeLocale(locale),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              );
            }).toList(),
          );
        }),
      ),
    );
  }

  Widget _getLanguageFlag(String languageCode) {
    String flag;
    switch (languageCode) {
      case 'en':
        flag = '🇺🇸';
        break;
      case 'hi':
        flag = '🇮🇳';
        break;
      default:
        flag = '🌐';
    }

    return Text(flag, style: const TextStyle(fontSize: 24));
  }

  Widget _buildNotificationSettings(
    BuildContext context,
    NotificationController controller,
    AppLocalizations l10n,
  ) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: Obx(() {
          final isGranted = controller.isPermissionGranted.value;
          final isLoading = controller.isLoading.value;
          return SwitchListTile(
            title: Text(l10n.enableNotifications),
            subtitle: Text(
              isGranted
                  ? 'Subscribed to news updates'
                  : 'Enable to receive news alerts',
            ),
            value: isGranted,
            onChanged: isLoading
                ? null
                : (value) => controller.toggleNotifications(value),
            secondary: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: isGranted
                    ? AppColors.successLight.withValues(alpha: 0.1)
                    : theme.colorScheme.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                isGranted
                    ? Icons.notifications_active_rounded
                    : Icons.notifications_off_rounded,
                color: isGranted
                    ? AppColors.successLight
                    : theme.colorScheme.primary,
              ),
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildFcmTokenSection(
    BuildContext context,
    NotificationController controller,
    ThemeData theme,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.key_rounded,
                  color: theme.colorScheme.primary,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  'FCM Token',
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),

                // Refresh button
                Obx(
                  () => IconButton(
                    onPressed: controller.isLoading.value
                        ? null
                        : controller.refreshToken,
                    icon: controller.isLoading.value
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.refresh_rounded, size: 20),
                    tooltip: 'Refresh Token',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Token display
            Obx(() {
              final token = controller.fcmToken.value;
              final isVisible = controller.isTokenVisible.value;

              if (token.isEmpty) {
                return Text(
                  'No token available',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.error,
                  ),
                );
              }

              return Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        isVisible ? token : '••••••••••••••••••••••••••••••••',
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontFamily: 'monospace',
                        ),
                        maxLines: isVisible ? 5 : 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8),
                    // Eye button
                    IconButton(
                      onPressed: controller.toggleTokenVisibility,
                      icon: Icon(
                        isVisible
                            ? Icons.visibility_off_rounded
                            : Icons.visibility_rounded,
                        size: 20,
                      ),
                      tooltip: isVisible ? 'Hide Token' : 'Show Token',
                      constraints: const BoxConstraints(),
                      padding: const EdgeInsets.all(8),
                    ),
                    // Copy button
                    IconButton(
                      onPressed: controller.copyToken,
                      icon: const Icon(Icons.copy_rounded, size: 20),
                      tooltip: 'Copy Token',
                      constraints: const BoxConstraints(),
                      padding: const EdgeInsets.all(8),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildAppInfo(BuildContext context, ThemeData theme) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    theme.colorScheme.primary,
                    theme.colorScheme.secondary,
                  ],
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(
                Icons.newspaper_rounded,
                size: 48,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'News App',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text('Version 1.0.0', style: theme.textTheme.bodySmall),
            const SizedBox(height: 8),
            Text(
              'Built with Flutter & GetX',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
