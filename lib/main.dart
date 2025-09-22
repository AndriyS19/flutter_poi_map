import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:test_maps/core/theme/app_theme.dart';
import 'package:test_maps/core/utils/database_helper.dart';
import 'package:test_maps/data/repositories/poi_repository.dart';
import 'package:test_maps/domain/usecases/clear_data_usecase.dart';
import 'package:test_maps/domain/usecases/get_pois_usecase.dart';
import 'package:test_maps/presentation/bloc/map_bloc.dart';
import 'package:test_maps/presentation/pages/map_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize database
  await DatabaseHelper.instance.initDatabase();
  
  // Setup dependency injection
  setupDependencies();
  
  runApp(MyApp());
}

void setupDependencies() {
  final getIt = GetIt.instance;
  
  // Repositories
  getIt.registerLazySingleton<PoiRepository>(() => PoiRepository());
  
  // Use cases
  getIt.registerLazySingleton<GetPoisUseCase>(
    () => GetPoisUseCase(getIt<PoiRepository>()),
  );

  getIt.registerLazySingleton<ClearPoisUseCase>(
    () => ClearPoisUseCase(getIt<PoiRepository>()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Map App',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: BlocProvider<MapBloc>(
        create: (context) => MapBloc(
          GetIt.instance<GetPoisUseCase>(),
          GetIt.instance<ClearPoisUseCase>(),
        ),
        child: const MapScreen(),
      ),
    );
  }
}
