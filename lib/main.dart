import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:get_it/get_it.dart";
import "package:rush_kebab/core/storage/hive_storage.dart";
import "package:rush_kebab/core/bloc/app_bloc_observer.dart";
import "package:rush_kebab/core/client/client.dart";
import "my_app.dart";

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown
  ]);

  Bloc.observer = AppBlocObserver();

  await HiveStorage.init();

  Client client = Client("http://localhost:8000/");
  GetIt.I.registerLazySingleton<Client>(() => client);

  runApp(const MyApp());
}