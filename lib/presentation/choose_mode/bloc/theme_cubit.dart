import 'package:flutter/material.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';

// class ThemeCubit extends HydratedCubit<ThemeMode> {}
class ThemeCubit extends HydratedCubit<ThemeMode> {
  // ThemeCubit(super.state);
  ThemeCubit() : super(ThemeMode.system);

  void updateTheme(ThemeMode themeMode) => emit(themeMode);

  // Serialization - writing to local storage
  // Deserialization - reading from local storage

  @override
  ThemeMode? fromJson(Map<String, dynamic> json) {
    // throw UnimplementedError();
    // return ThemeMode.values[json['theme'] as int];
    return ThemeMode.values.byName(json["theme"] as String);
  }

  @override
  Map<String, dynamic>? toJson(ThemeMode state) {
    // throw UnimplementedError();
    // return {'theme': state.index};
    return {"theme": state.name};
  }
}
