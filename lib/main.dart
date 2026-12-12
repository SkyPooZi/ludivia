import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'common/bloc/theme/theme_cubit.dart';
import 'config/bloc_observer.dart';
import 'config/bloc_provider.dart';
import 'config/router.dart';
import 'core/firebase/firebase_service_impl.dart';
import 'core/notification/notification_service_impl.dart';
import 'core/styles/themes/theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = AppBlocObserver();

  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await GetStorage.init();

  await FirebaseServiceImpl.instance.init();
  final notifications = NotificationServiceImpl();
  await notifications.init();

  await initializeDateFormatting('id_ID', null).then((_) => runApp(MyApp()));

  // Not awaited so the first frame isn't blocked; Android shows the dialog only until the user decides.
  notifications.requestPermission();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: AppProviders().providers,
      child: BlocBuilder<ThemeCubit, ThemeState>(
        builder: (context, state) {
          return MaterialApp.router(
            title: 'Ludivia',
            debugShowCheckedModeBanner: false,
            theme: Themes.lightTheme,
            darkTheme: Themes.darkTheme,
            themeMode: state.themeMode,
            routerConfig: AppRouter().router,
            locale: const Locale('id', 'ID'),
            supportedLocales: const [Locale('id', 'ID'), Locale('en')],
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
          );
        },
      ),
    );
  }
}
