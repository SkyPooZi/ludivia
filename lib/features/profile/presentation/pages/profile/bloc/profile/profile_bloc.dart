import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../../../core/exception/network_exception.dart';
import '../../../../../domain/entities/profile_entity.dart';
import '../../../../../domain/usecases/export_collection_csv.dart';
import '../../../../../domain/usecases/get_profile.dart';
import '../../../../../domain/usecases/set_backlog_reminder.dart';
import '../../../../../domain/usecases/update_profile_name.dart';
import '../../../../../domain/usecases/update_weekly_target.dart';

part 'profile_event.dart';

part 'profile_state.dart';

part 'profile_bloc.freezed.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final GetProfile getProfile;
  final UpdateProfileName updateProfileName;
  final UpdateWeeklyTarget updateWeeklyTarget;
  final SetBacklogReminder setBacklogReminder;
  final ExportCollectionCsv exportCollectionCsv;

  StreamSubscription<void>? _subscription;

  ProfileBloc({
    required this.getProfile,
    required this.updateProfileName,
    required this.updateWeeklyTarget,
    required this.setBacklogReminder,
    required this.exportCollectionCsv,
    Stream<void>? changes,
  }) : super(const ProfileInitial()) {
    on<StartedProfileEvent>((event, emit) async {
      emit(const ProfileLoading());
      await _load(emit);
    });

    on<RefreshedProfileEvent>((event, emit) async {
      await _load(emit);
    });

    on<NameChangedProfileEvent>((event, emit) async {
      final result = await updateProfileName.execute(name: event.name);
      await result.fold(
        (failure) async => _feedback(emit, failure.message, isError: true),
        (_) => _load(emit),
      );
    });

    on<WeeklyTargetChangedProfileEvent>((event, emit) async {
      final result = await updateWeeklyTarget.execute(hours: event.hours);
      await result.fold(
        (failure) async => _feedback(emit, failure.message, isError: true),
        (_) async {
          await _load(emit);
          _feedback(emit, 'Target mingguan ${event.hours} jam disimpan');
        },
      );
    });

    on<ReminderToggledProfileEvent>((event, emit) async {
      final result = await setBacklogReminder.execute(enabled: event.enabled);
      await result.fold(
        (failure) async => _feedback(emit, failure.message, isError: true),
        (active) async {
          await _load(emit);
          if (event.enabled && !active) {
            _feedback(
              emit,
              'Izin notifikasi ditolak, pengingat tidak aktif',
              isError: true,
            );
          } else {
            _feedback(
              emit,
              active
                  ? 'Pengingat aktif setiap Jumat pukul 20.00'
                  : 'Pengingat dimatikan',
            );
          }
        },
      );
    });

    on<ExportRequestedProfileEvent>((event, emit) async {
      final current = state;
      if (current is! ProfileLoaded) return;
      emit(current.copyWith(exporting: true));
      final result = await exportCollectionCsv.execute();
      final latest = state;
      if (latest is! ProfileLoaded) return;
      result.fold(
        (failure) => emit(
          latest.copyWith(
            exporting: false,
            feedback: failure.message,
            feedbackIsError: true,
            feedbackId: latest.feedbackId + 1,
          ),
        ),
        (path) => emit(
          latest.copyWith(
            exporting: false,
            exportPath: path,
            exportToken: latest.exportToken + 1,
          ),
        ),
      );
    });

    _subscription = changes?.listen((_) {
      if (!isClosed && state is! ProfileInitial) {
        add(const ProfileEvent.refreshed());
      }
    });
  }

  Future<void> _load(Emitter<ProfileState> emit) async {
    final current = state;
    final previous = current is ProfileLoaded ? current : null;
    final result = await getProfile.execute();
    result.fold(
      (failure) => emit(ProfileError(failure: failure)),
      (profile) => emit(
        ProfileLoaded(
          profile: profile,
          feedbackId: previous?.feedbackId ?? 0,
          exportPath: previous?.exportPath,
          exportToken: previous?.exportToken ?? 0,
        ),
      ),
    );
  }

  void _feedback(
    Emitter<ProfileState> emit,
    String message, {
    bool isError = false,
  }) {
    final current = state;
    if (current is! ProfileLoaded) return;
    emit(
      current.copyWith(
        feedback: message,
        feedbackIsError: isError,
        feedbackId: current.feedbackId + 1,
      ),
    );
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
