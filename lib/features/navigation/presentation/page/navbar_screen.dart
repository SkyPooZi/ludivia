import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

import '../../../../config/router.dart';
import '../../../../core/styles/colors/colors.dart';
import '../../../../core/styles/icons/icons.dart';
import '../../../backlog/presentation/pages/backlog/page/backlog_screen.dart';
import '../../../collection/presentation/pages/collection/page/collection_screen.dart';
import '../../../profile/presentation/pages/profile/page/profile_screen.dart';
import '../../../statistics/presentation/pages/statistics/page/statistics_screen.dart';
import '../bloc/navbar_cubit.dart';
import '../widget/nav_item_icon.dart';

class NavbarScreen extends StatefulWidget {
  final int? index;

  const NavbarScreen({super.key, this.index});

  @override
  State<NavbarScreen> createState() => _NavbarScreenState();
}

class _NavbarScreenState extends State<NavbarScreen> {
  late final PersistentTabController _controller;
  StreamSubscription<NavbarState>? _subscription;

  @override
  void initState() {
    super.initState();
    _controller = PersistentTabController(initialIndex: widget.index ?? 0);
    _subscription = context.read<NavbarCubit>().stream.listen((state) {
      if (_controller.index != state.tabIndex) {
        _controller.jumpToTab(state.tabIndex);
      }
    });
  }

  @override
  void dispose() {
    _subscription?.cancel();
    _controller.dispose();
    super.dispose();
  }

  ItemConfig _tab(IconData icon, String label) {
    return ItemConfig(
      icon: NavItemIcon(icon: icon, label: label, selected: true),
      inactiveIcon: NavItemIcon(icon: icon, label: label, selected: false),
      activeForegroundColor: ColorsResources.yellow,
      inactiveForegroundColor: ColorsResources.darkMuted,
    );
  }

  List<PersistentTabConfig> _tabs() {
    return [
      PersistentTabConfig(
        screen: const CollectionScreen(),
        item: _tab(IconsThemes.collection, 'Koleksi'),
      ),
      PersistentTabConfig(
        screen: const BacklogScreen(),
        item: _tab(IconsThemes.backlog, 'Backlog'),
      ),
      PersistentTabConfig.noScreen(
        item: ItemConfig(
          icon: const Icon(IconsThemes.add),
          activeForegroundColor: ColorsResources.yellow,
          inactiveForegroundColor: ColorsResources.black,
          iconSize: 32,
        ),
        onPressed: (context) => context.push(Routes.gameFormLocation()),
      ),
      PersistentTabConfig(
        screen: const StatisticsScreen(),
        item: _tab(IconsThemes.statistics, 'Statistik'),
      ),
      PersistentTabConfig(
        screen: const ProfileScreen(),
        item: _tab(IconsThemes.profile, 'Profil'),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final barColor = isDark
        ? ColorsResources.darkBackground
        : ColorsResources.offWhite;

    return PersistentTabView(
      controller: _controller,
      tabs: _tabs(),
      backgroundColor: theme.scaffoldBackgroundColor,
      navBarBuilder: (config) => Style13BottomNavBar(
        navBarConfig: config,
        height: 64,
        middleItemSize: 56,
        navBarDecoration: NavBarDecoration(
          color: barColor,
          border: const Border(
            top: BorderSide(color: ColorsResources.yellow, width: 2),
          ),
          padding: EdgeInsets.zero,
        ),
      ),
    );
  }
}
