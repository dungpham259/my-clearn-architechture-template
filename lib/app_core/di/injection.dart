import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:voice_memory/data/data_sources/local/hive_local_data_source.dart';
import 'package:voice_memory/data/data_sources/local/local_data_source.dart';

import 'injection.config.dart';

final GetIt getIt = GetIt.instance;

@InjectableInit()
Future<void> configureDependencies() async {
  // Initialize Hive first as it needs async initialization
  final localDataSource = HiveLocalDataSource();
  await localDataSource.init();

  // Register the pre-initialized LocalDataSource instance manually
  // since it needs async initialization
  getIt.registerSingleton<LocalDataSource>(localDataSource);

  // Configure all other dependencies via Injectable
  getIt.init();
}
