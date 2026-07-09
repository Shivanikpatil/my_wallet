import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'identity_cubit.dart';
import 'identity_state.dart';
import '../circuits/circuits_cubit.dart';
import '../circuits/circuits_state.dart';
import '../credentials/credential_page.dart';

class IdentityPage extends StatelessWidget {
  const IdentityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Polygon ID Identity")),
      body: BlocBuilder<IdentityCubit, IdentityState>(
        builder: (context, state) {
          if (state is IdentityLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is IdentityLoaded) {
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("DID: ${state.did}", style: const TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text("Network: ${state.network}"),
                  Text("Identity Status: ${state.isNew ? 'Freshly Created' : 'Restored from Storage'}"),
                  const Divider(height: 32),
                  const Text("Circuits Status:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  BlocBuilder<CircuitsCubit, CircuitsState>(
                    builder: (context, cState) {
                      if (cState is CircuitsDownloading) {
                        return Column(
                          children: [
                            const Text("Downloading circuits..."),
                            LinearProgressIndicator(value: cState.progress > 0 ? cState.progress : null),
                          ],
                        );
                      } else if (cState is CircuitsDownloaded) {
                        return Column(
                          children: [
                            const Text("Circuits Ready ✅"),
                            const SizedBox(height: 16),
                            ElevatedButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => CredentialPage(
                                      genesisDid: state.did,
                                    ),
                                  ),
                                );
                              },
                              child: const Text("Go to Credentials"),
                            ),
                          ],
                        );
                      } else if (cState is CircuitsError) {
                        return Text("Error: ${cState.message}", style: const TextStyle(color: Colors.red));
                      }
                      return ElevatedButton(
                        onPressed: () => context.read<CircuitsCubit>().checkAndDownloadCircuits(),
                        child: const Text("Download Circuits"),
                      );
                    },
                  ),
                ],
              ),
            );
          } else if (state is IdentityError) {
            return Center(child: Text("Error: ${state.message}"));
          }
          return Center(
            child: ElevatedButton(
              onPressed: () => context.read<IdentityCubit>().loadIdentity(),
              child: const Text("Initialize Identity"),
            ),
          );
        },
      ),
    );
  }
}
