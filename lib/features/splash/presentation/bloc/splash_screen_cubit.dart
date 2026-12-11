import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'splash_screen_state.dart';

part 'splash_screen_cubit.freezed.dart';

class SplashScreenCubit extends Cubit<SplashScreenState> {
  SplashScreenCubit() : super(const SplashScreenState());

  Future<void> start({
    Duration delay = const Duration(milliseconds: 1800),
  }) async {
    await Future<void>.delayed(delay);
    if (!isClosed) emit(state.copyWith(isDone: true));
  }
}
