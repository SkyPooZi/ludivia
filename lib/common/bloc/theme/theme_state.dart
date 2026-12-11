part of 'theme_cubit.dart';

@freezed
abstract class ThemeState with _$ThemeState {
  const factory ThemeState({@Default(ThemeMode.dark) ThemeMode themeMode}) =
      _ThemeState;
}
