import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:polygonid_flutter_sdk/sdk/polygon_id_sdk.dart';
import 'core/polygonid_env.dart';
import 'data/polygonid_repository.dart';
import 'data/secure_key_store.dart';
import 'features/identity/identity_cubit.dart';
import 'features/circuits/circuits_cubit.dart';
import 'features/credentials/credential_cubit.dart';
import 'features/proof/proof_cubit.dart';
import 'features/identity/identity_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final repository = PolygonIdRepository();
  final keyStore = SecureKeyStore();

  // Initialize SDK
  try {
    await repository.init(PolygonIdEnv.amoy);
  } catch (e) {
    // In a real app, handle initialization failure
    debugPrint("SDK Init Error: $e");
  }

  runApp(
    MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: repository),
        RepositoryProvider.value(value: keyStore),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => IdentityCubit(repository, keyStore)..loadIdentity(),
          ),
          BlocProvider(
            create: (context) => CircuitsCubit(repository)..checkAndDownloadCircuits(),
          ),
          BlocProvider(
            create: (context) => CredentialCubit(repository),
          ),
          BlocProvider(
            create: (context) => ProofCubit(repository),
          ),
        ],
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Polygon ID Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const IdentityPage(),
    );
  }
}
