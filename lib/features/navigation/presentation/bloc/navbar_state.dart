part of 'navbar_cubit.dart';

@freezed
abstract class NavbarState with _$NavbarState {
  const factory NavbarState({required int tabIndex}) = _NavbarState;
}
