import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:device_preview/device_preview.dart';

import 'Features/login/di/injection_container.dart';
import 'Features/login/presentation/pages/login_page.dart';
import 'Features/login/routes/login_routes.dart';
import 'Features/publications/di/injection_container.dart';
import 'Features/publications/presentation/pages/publications_page.dart';
import 'Features/publications/routes/publications_routes.dart';
import 'Features/sigin/di/injection_container.dart';
import 'Features/sigin/presentation/pages/sigin_page.dart';
import 'Features/sigin/routes/sigin_routes.dart';
import 'Theme/theme.dart';
import 'Theme/util.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: !const bool.fromEnvironment('dart.vm.product'),
      builder: (_) => const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = createTextTheme(context, 'Roboto', 'Roboto');
    final materialTheme = MaterialTheme(textTheme);
    final lightTheme = materialTheme.light().copyWith(
          textTheme: textTheme,
          primaryTextTheme: textTheme,
        );
    final darkTheme = materialTheme.dark().copyWith(
          textTheme: textTheme,
          primaryTextTheme: textTheme,
        );

    return MultiProvider(
      providers: [
        LoginInjectionContainer.provider(),
        SiginInjectionContainer.provider(),
        PublicationsInjectionContainer.provider(),
      ],
      child: MaterialApp(
        title: 'Anfibios',
        theme: lightTheme,
        darkTheme: darkTheme,
        themeMode: ThemeMode.system,
        initialRoute: LoginRoutes.login,
        routes: {
          LoginRoutes.login: (_) => const LoginPage(),
          SiginRoutes.sigin: (_) => const SiginPage(),
          PublicationsRoutes.publications: (_) => const PublicationsPage(),
        },
        locale: DevicePreview.locale(context),
        builder: DevicePreview.appBuilder,
      ),
    );
  }
}
