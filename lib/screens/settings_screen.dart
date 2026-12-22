import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/activity_type.dart';
import '../models/habit_item.dart';
import '../providers/user_provider.dart';
import '../services/localization_service.dart';
import '../theme/app_colors.dart';
import '../widgets/time_input_dialog.dart';
import 'tempo_dialog.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userProvider = context.watch<UserProvider>();
    final profile = userProvider.profile;
    final lang = userProvider.languageCode;
    final activeType = userProvider.activeActivityType;

    return Scaffold(
      backgroundColor: AppColors.bg(context),
      appBar: AppBar(
        title: Text(
          LocalizationService.tr('tab_settings', lang),
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.text(context),
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        children: [
          // Active Mode Card
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: AppColors.card(context),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.cardBorder(context)),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: activeType.color.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(activeType.icon, color: activeType.color, size: 24),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        lang == 'pl'
                            ? 'Aktualny tryb aktywności'
                            : (lang == 'de'
                                ? 'Aktueller Aktivitätsmodus'
                                : (lang == 'es'
                                    ? 'Modo de actividad actual'
                                    : 'Active activity mode')),
                        style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        activeType.getLocalizedName(lang),
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: activeType.color,
                        ),
                      ),
                    ],
                  ),
                ),
                OutlinedButton(
                  onPressed: () => _showModePicker(context, userProvider),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: activeType.color),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  ),
                  child: Text(
                    lang == 'pl' ? 'Zmień' : (lang == 'de' ? 'Ändern' : (lang == 'es' ? 'Cambiar' : 'Change')),
                    style: TextStyle(color: activeType.color, fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Profile Card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.card(context),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppColors.cardBorder(context)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        profile.name,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.text(context),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        activeType.streakText(profile.streakWeeks, lang),
                        style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Options section
          Container(
            decoration: BoxDecoration(
              color: AppColors.card(context),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppColors.cardBorder(context)),
            ),
            child: Column(
              children: [
                // Goal Edit
                ListTile(
                  leading: Icon(Icons.flag_outlined, color: activeType.color),
                  title: Text(
                    LocalizationService.tr('weekly_goal_header', lang),
                    style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.textDark),
                  ),
                  subtitle: Text(
                    '${userProvider.currentModeWeeklyGoal.toInt()} km (${activeType.getLocalizedName(lang)})',
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 14, color: AppColors.textSecondary),
                  onTap: () => _showEditGoalDialog(context, userProvider.currentModeWeeklyGoal, activeType),
                ),
                const Divider(height: 1, indent: 56, color: AppColors.divider),

                // Tempo settings
                ListTile(
                  leading: Icon(Icons.speed, color: activeType.color),
                  title: Text(
                    '${LocalizationService.tr('tempo_settings', lang)}: ${activeType.getLocalizedName(lang)}',
                    style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.textDark),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text(
                    LocalizationService.tr('tempo_desc', lang),
                    style: TextStyle(color: AppColors.textSecondary),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 14, color: AppColors.textSecondary),
                  onTap: () => TempoSettingsDialog.show(context, mode: activeType),
                ),
                const Divider(height: 1, indent: 56, color: AppColors.divider),

                // Dark Mode toggle
                SwitchListTile(
                  secondary: Icon(
                    userProvider.isDarkMode ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
                    color: AppColors.forestGreenAccent,
                  ),
                  title: Text(
                    lang == 'pl'
                        ? 'Tryb ciemny'
                        : lang == 'de'
                            ? 'Dunkelmodus'
                            : lang == 'es'
                                ? 'Modo oscuro'
                                : 'Dark mode',
                    style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.text(context)),
                  ),
                  value: userProvider.isDarkMode,
                  activeThumbColor: AppColors.forestGreenAccent,
                  onChanged: (val) => userProvider.setDarkMode(val),
                ),
                const Divider(height: 1, indent: 56, color: AppColors.divider),

                // Language change
                ListTile(
                  leading: const Icon(Icons.language, color: AppColors.forestGreen),
                  title: Text(
                    lang == 'pl' ? 'Język aplikacji' : lang == 'de' ? 'Sprache' : lang == 'es' ? 'Idioma' : 'Language',
                    style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.textDark),
                  ),
                  subtitle: Text(
                    '${LocalizationService.languageFlags[lang]} ${LocalizationService.languageNames[lang]}',
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 14, color: AppColors.textSecondary),
                  onTap: () => _showLanguagePicker(context, userProvider),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Scheduled habit prompts header
          Text(
            _habitsTitle(lang, activeType),
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.text(context),
            ),
          ),
          const SizedBox(height: 10),

          // Habits list
          Container(
            decoration: BoxDecoration(
              color: AppColors.card(context),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppColors.cardBorder(context)),
            ),
            child: Column(
              children: [
                if (profile.habits.isEmpty)
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Text(
                      lang == 'pl' ? 'Brak zdefiniowanych powodów do aktywności.' : 'No activity reasons defined.',
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  )
                else
                  ...List.generate(profile.habits.length, (i) {
                    final habit = profile.habits[i];
                    final hasTime = habit.triggerTime != null;

                    return Column(
                      children: [
                        ListTile(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
                          onTap: () async {
                            final picked = await TimeInputDialog.show(context, initialTime: habit.triggerTime);
                            if (picked != null) {
                              final updated = List<HabitItem>.from(profile.habits);
                              updated[i] = updated[i].copyWith(triggerTime: picked, isEnabled: true);
                              userProvider.updateHabits(updated);
                            }
                          },
                          title: Text(
                            habit.getLocalizedTitle(lang),
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppColors.text(context),
                            ),
                          ),
                          subtitle: Text(
                            hasTime
                                ? '${LocalizationService.tr('set_hour', lang)}: ${habit.triggerTime!.format(context)}'
                                : LocalizationService.tr('not_applicable', lang),
                            style: TextStyle(
                              fontSize: 12,
                              color: hasTime ? AppColors.forestGreen : AppColors.textSecondary,
                              fontWeight: hasTime ? FontWeight.bold : FontWeight.normal,
                            ),
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Switch(
                                value: hasTime && habit.isEnabled,
                                activeThumbColor: AppColors.forestGreen,
                                activeTrackColor: AppColors.softGreenTint,
                                onChanged: (val) async {
                                  if (val) {
                                    final picked = await TimeInputDialog.show(
                                      context,
                                      initialTime: const TimeOfDay(hour: 18, minute: 0),
                                    );
                                    if (picked != null) {
                                      final updated = List<HabitItem>.from(profile.habits);
                                      updated[i] = updated[i].copyWith(triggerTime: picked, isEnabled: true);
                                      userProvider.updateHabits(updated);
                                    }
                                  } else {
                                    final updated = List<HabitItem>.from(profile.habits);
                                    updated[i] = updated[i].copyWith(clearTime: true, isEnabled: false);
                                    userProvider.updateHabits(updated);
                                  }
                                },
                              ),
                              IconButton(
                                icon: const Icon(Icons.close_rounded, size: 20, color: AppColors.textSecondary),
                                tooltip: lang == 'pl' ? 'Usuń pozycję' : 'Remove',
                                onPressed: () {
                                  final updated = List<HabitItem>.from(profile.habits);
                                  updated.removeAt(i);
                                  userProvider.updateHabits(updated);
                                },
                              ),
                            ],
                          ),
                        ),
                        if (i < profile.habits.length - 1)
                          const Divider(height: 1, indent: 16, color: AppColors.divider),
                      ],
                    );
                  }),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // Add custom habit button
          Center(
            child: TextButton.icon(
              onPressed: () => _showAddCustomHabitDialog(context, userProvider, lang),
              icon: const Icon(Icons.add_rounded, color: AppColors.forestGreen),
              label: Text(
                LocalizationService.tr('add_custom_walk', lang),
                style: TextStyle(
                  color: AppColors.forestGreen,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
          ),

          const SizedBox(height: 32),

          // Reset App button
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.card(context),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.redAccent.withValues(alpha: 0.3)),
            ),
            child: Center(
              child: OutlinedButton.icon(
                onPressed: () => _confirmResetApp(context, userProvider, lang),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.redAccent,
                  side: const BorderSide(color: Colors.redAccent, width: 1.5),
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                icon: const Icon(Icons.restart_alt_rounded, size: 22),
                label: Text(
                  LocalizationService.tr('reset_app', lang),
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                ),
              ),
            ),
          ),

          const SizedBox(height: 28),

          // Version info
          Center(
            child: Column(
              children: [
                const Text(
                  'My Steps',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.textSecondary,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  lang == 'pl' ? 'Wersja 1.0.5' : 'Version 1.0.5',
                  style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  void _showModePicker(BuildContext context, UserProvider userProvider) {
    final lang = userProvider.languageCode;
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Text(
                LocalizationService.tr('select_mode', lang),
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textDark),
              ),
            ),
            const SizedBox(height: 12),
            ...ActivityType.userSelectableModes.map((type) {
              final isSelected = type == userProvider.activeActivityType;
              final currentGoal = userProvider.profile.getGoalForMode(type);
              return ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: type.color.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(type.icon, color: type.color, size: 24),
                ),
                title: Text(
                  type.getLocalizedName(lang),
                  style: TextStyle(
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                    color: isSelected ? type.color : AppColors.textDark,
                  ),
                ),
                subtitle: Text('${LocalizationService.tr('weekly_goal_header', lang)}: ${currentGoal.toInt()} km'),
                trailing: isSelected ? Icon(Icons.check_circle_rounded, color: type.color) : null,
                onTap: () {
                  Navigator.pop(ctx);
                  userProvider.setActiveActivityType(type);
                },
              );
            }),
          ],
        ),
      ),
    );
  }

  void _showEditGoalDialog(BuildContext context, double currentGoal, ActivityType activeType) {
    double tempGoal = currentGoal;
    double maxGoal = currentGoal > 50 ? (currentGoal + 10) : 50.0;
    final lang = context.read<UserProvider>().languageCode;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text('${LocalizationService.tr('edit', lang)}: ${activeType.getLocalizedName(lang)}'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '${tempGoal.toInt()} km',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: activeType.color),
              ),
              Row(
                children: [
                  Expanded(
                    child: Slider(
                      value: tempGoal.clamp(1.0, maxGoal),
                      min: 1,
                      max: maxGoal,
                      divisions: (maxGoal - 1).toInt(),
                      activeColor: activeType.color,
                      onChanged: (v) => setDialogState(() => tempGoal = v),
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () {
                      setDialogState(() {
                        maxGoal += 10;
                        tempGoal += 5;
                      });
                    },
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 38,
                          height: 38,
                          decoration: BoxDecoration(
                            color: activeType.color.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(Icons.add_rounded, color: activeType.color, size: 22),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          lang == 'pl' ? 'Więcej' : 'More',
                          style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: activeType.color),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(LocalizationService.tr('cancel', lang)),
            ),
            ElevatedButton(
              onPressed: () {
                context.read<UserProvider>().setGoalForMode(activeType, tempGoal);
                Navigator.pop(ctx);
              },
              style: ElevatedButton.styleFrom(backgroundColor: activeType.color),
              child: Text(LocalizationService.tr('save', lang)),
            ),
          ],
        ),
      ),
    );
  }

  void _showLanguagePicker(BuildContext context, UserProvider userProvider) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: LocalizationService.languageNames.entries.map((entry) {
            final isSelected = entry.key == userProvider.languageCode;
            return ListTile(
              leading: Text(
                LocalizationService.languageFlags[entry.key] ?? '🦫',
                style: TextStyle(fontSize: 24),
              ),
              title: Text(
                entry.value,
                style: TextStyle(
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  color: isSelected ? AppColors.forestGreen : AppColors.textDark,
                ),
              ),
              trailing: isSelected
                  ? const Icon(Icons.check, color: AppColors.forestGreen)
                  : null,
              onTap: () {
                userProvider.setLanguage(entry.key);
                Navigator.pop(ctx);
              },
            );
          }).toList(),
        ),
      ),
    );
  }

  void _showAddCustomHabitDialog(BuildContext context, UserProvider userProvider, String lang) {
    final customController = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(LocalizationService.tr('add_custom_walk', lang)),
        content: TextField(
          controller: customController,
          decoration: InputDecoration(
            hintText: lang == 'pl'
                ? 'np. Spacer po obiedzie, spacer z partnerem'
                : 'e.g. Afternoon walk, walk with partner',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(LocalizationService.tr('cancel', lang)),
          ),
          ElevatedButton(
            onPressed: () {
              final text = customController.text.trim();
              if (text.isNotEmpty) {
                final updated = List<HabitItem>.from(userProvider.profile.habits);
                updated.add(HabitItem(
                  id: 'custom_${DateTime.now().millisecondsSinceEpoch}',
                  titlePl: text,
                  titleEn: text,
                  titleDe: text,
                  titleEs: text,
                  promptPl: 'Czas na Twój zaplanowany spacer: $text!',
                  promptEn: 'Time for your scheduled walk: $text!',
                  promptDe: 'Zeit für deinen geplanten Spaziergang: $text!',
                  promptEs: '¡Hora de tu paseo programado: $text!',
                  triggerTime: null,
                  isCustom: true,
                ));
                userProvider.updateHabits(updated);
              }
              Navigator.pop(ctx);
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.forestGreen),
            child: Text(lang == 'pl' ? 'Dodaj' : 'Add'),
          ),
        ],
      ),
    );
  }

  void _confirmResetApp(BuildContext context, UserProvider userProvider, String lang) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          LocalizationService.tr('reset_dialog_title', lang),
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: Text(
          LocalizationService.tr('reset_dialog_desc', lang),
          style: TextStyle(fontSize: 14, height: 1.4),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(LocalizationService.tr('cancel', lang)),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(ctx);
              await userProvider.resetApp();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
            ),
            child: Text(LocalizationService.tr('reset_app', lang)),
          ),
        ],
      ),
    );
  }

  // Returns a mode-aware "Why go for a [walk/run/ride/nordic walk]" header.
  static String _habitsTitle(String lang, ActivityType mode) {
    switch (lang) {
      case 'en':
        switch (mode) {
          case ActivityType.run:
          case ActivityType.jog:
            return 'Why go for a run';
          case ActivityType.bike:
            return 'Why go for a ride';
          case ActivityType.nordicWalk:
            return 'Why do Nordic walking';
          default:
            return 'Why go for a walk';
        }
      case 'de':
        switch (mode) {
          case ActivityType.run:
          case ActivityType.jog:
            return 'Warum laufen gehen';
          case ActivityType.bike:
            return 'Warum Fahrrad fahren';
          case ActivityType.nordicWalk:
            return 'Warum Nordic Walking';
          default:
            return 'Warum spazieren gehen';
        }
      case 'es':
        switch (mode) {
          case ActivityType.run:
          case ActivityType.jog:
            return 'Por qué salir a correr';
          case ActivityType.bike:
            return 'Por qué salir en bici';
          case ActivityType.nordicWalk:
            return 'Por qué hacer Nordic walking';
          default:
            return 'Por qué salir a caminar';
        }
      default: // 'pl'
        switch (mode) {
          case ActivityType.run:
          case ActivityType.jog:
            return 'Dlaczego warto pobiegać';
          case ActivityType.bike:
            return 'Dlaczego warto pojechać na rower';
          case ActivityType.nordicWalk:
            return 'Dlaczego warto wyjść na Nordic Walking';
          default:
            return 'Dlaczego warto wyjść na spacer';
        }
    }
  }
}
