import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../features/circuits/circuits_screen.dart';
import '../features/curves/curves_screen.dart';
import '../features/history/history_screen.dart';
import '../features/history/reading_detail_screen.dart';
import '../features/identify/identify_screen.dart';
import '../features/log/log_screen.dart';
import '../features/parts/bin_screen.dart';
import '../features/parts/part_screen.dart';
import '../features/parts/parts_screen.dart';
import '../features/settings/settings_screen.dart';
import '../features/shell/app_shell.dart';

final _rootKey = GlobalKey<NavigatorState>();

/// The shell's pages have no Scaffold of their own, and the page transition
/// paints an opaque background over the shell's. A transparent Material on
/// each page keeps list tiles' ink and highlights above that background.
Widget _page(Widget screen) =>
    Material(type: MaterialType.transparency, child: screen);

final router = GoRouter(
  navigatorKey: _rootKey,
  initialLocation: '/identify',
  routes: [
    ShellRoute(
      builder: (context, state, child) => AppShell(child: child),
      routes: [
        GoRoute(
          path: '/identify',
          builder: (c, s) => _page(const IdentifyScreen()),
        ),
        GoRoute(
          path: '/curves',
          builder: (c, s) => _page(
            CurvesScreen(
              sweepId: int.tryParse(s.uri.queryParameters['sweep'] ?? ''),
            ),
          ),
        ),
        GoRoute(
          path: '/history',
          builder: (c, s) => _page(const HistoryScreen()),
          routes: [
            GoRoute(
              path: ':id',
              builder: (c, s) => _page(
                ReadingDetailScreen(id: int.parse(s.pathParameters['id']!)),
              ),
            ),
          ],
        ),
        GoRoute(
          path: '/parts',
          builder: (c, s) => _page(const PartsScreen()),
          routes: [
            GoRoute(
              path: ':id',
              builder: (c, s) =>
                  _page(PartScreen(id: int.parse(s.pathParameters['id']!))),
            ),
          ],
        ),
        GoRoute(
          path: '/bins/:id',
          builder: (c, s) =>
              _page(BinScreen(id: int.parse(s.pathParameters['id']!))),
        ),
        GoRoute(
          path: '/settings',
          builder: (c, s) => _page(const SettingsScreen()),
        ),
        GoRoute(path: '/log', builder: (c, s) => _page(const LogScreen())),
        GoRoute(
          path: '/circuits',
          builder: (c, s) => _page(const CircuitsScreen()),
        ),
      ],
    ),
  ],
);
