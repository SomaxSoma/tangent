import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'theme_controller.g.dart';

enum AppThemeMode { system, light, dark }

@Riverpod(keepAlive: true)
class ThemeController extends _$ThemeController {
  static const String _key = 'app_theme_mode';

  @override
  Future<AppThemeMode> build() async {
    final SharedPreferences p = await SharedPreferences.getInstance();
    return AppThemeMode.values.byName(p.getString(_key) ?? 'system');
  }

  Future<void> set(AppThemeMode mode) async {
    state = AsyncData<AppThemeMode>(mode);
    final SharedPreferences p = await SharedPreferences.getInstance();
    await p.setString(_key, mode.name);
  }
}

ThemeMode toThemeMode(AppThemeMode m) => switch (m) {
      AppThemeMode.system => ThemeMode.system,
      AppThemeMode.light  => ThemeMode.light,
      AppThemeMode.dark   => ThemeMode.dark,
    };
