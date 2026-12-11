import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../config/router.dart';
import '../../../../core/styles/colors/colors.dart';
import '../../../../core/styles/images/images.dart';
import '../../../../core/styles/typography/text_styles.dart';
import '../bloc/splash_screen_cubit.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _anim = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 700),
  )..forward();

  @override
  void initState() {
    super.initState();
    context.read<SplashScreenCubit>().start();
  }

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final curved = CurvedAnimation(parent: _anim, curve: Curves.easeOutBack);
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
      child: BlocListener<SplashScreenCubit, SplashScreenState>(
        listenWhen: (a, b) => !a.isDone && b.isDone,
        listener: (context, state) => context.go(Routes.navbarPath),
        child: Scaffold(
          backgroundColor: ColorsResources.yellow,
          body: SizedBox.expand(
            child: Stack(
              alignment: Alignment.center,
              children: [
                FadeTransition(
                  opacity: _anim,
                  child: ScaleTransition(
                    scale: Tween<double>(begin: 0.85, end: 1).animate(curved),
                    child: SvgPicture.asset(ImagesThemes.logoFull, width: 190),
                  ),
                ),
                Positioned(
                  bottom: 40,
                  child: Text(
                    'GAME COLLECTION & BACKLOG TRACKER',
                    style: tsOverline(
                      ColorsResources.black.withValues(alpha: 0.6),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
