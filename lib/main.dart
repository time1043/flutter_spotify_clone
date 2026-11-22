import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spotify_clone/core/configs/theme/app_theme.dart';
import 'package:flutter_spotify_clone/presentation/choose_mode/bloc/theme_cubit.dart';
import 'package:flutter_spotify_clone/presentation/splash/pages/splash.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_provider/path_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  // https://pub.dev/packages/hydrated_bloc
  WidgetsFlutterBinding.ensureInitialized();
  HydratedBloc.storage = await HydratedStorage.build(
    storageDirectory: kIsWeb
        ? HydratedStorageDirectory.web
        : HydratedStorageDirectory((await getTemporaryDirectory()).path),
  );
  // https://supabase.com/docs/guides/getting-started/tutorials/with-flutter
  await Supabase.initialize(
    url: 'https://jvtpxrsvjhgkkfnbuimz.supabase.co',
    anonKey: 'sb_publishable_sr0cCd4jEX7VNPgWBhlVXA_G1QrDzPA',
  );

  runApp(const MainApp());
}

final supabase = Supabase.instance.client;

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MultiBlocProvider is a widget that provides access to multiple Blocs
    // BlocBuilder is a widget that rebuilds itself whenever the state of a Bloc changes (listens to the state of a Bloc)
    return MultiBlocProvider(
      providers: [BlocProvider(create: (_) => ThemeCubit())],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, mode) => MaterialApp(
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: mode,
          debugShowCheckedModeBanner: false,
          home: const SplashPage(),
        ),
      ),
    );
  }
}
