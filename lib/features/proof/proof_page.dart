import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'proof_cubit.dart';
import 'proof_state.dart';
import '../identity/identity_cubit.dart';

class ProofPage extends StatefulWidget {
  final String genesisDid;
  const ProofPage({super.key, required this.genesisDid});

  @override
  State<ProofPage> createState() => _ProofPageState();
}

class _ProofPageState extends State<ProofPage> {
  final TextEditingController _messageController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Generate Proof")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text(
              "Paste the Proof Request (iden3comm message) below:",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _messageController,
              decoration: const InputDecoration(
                labelText: "Proof Request JSON",
                border: OutlineInputBorder(),
              ),
              maxLines: 5,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () async {
                final privateKey = await context.read<IdentityCubit>().getPrivateKey();
                if (privateKey != null && _messageController.text.isNotEmpty && mounted) {
                  context.read<ProofCubit>().generateProof(
                        message: _messageController.text,
                        genesisDid: widget.genesisDid,
                        privateKey: privateKey,
                      );
                }
              },
              child: const Text("Generate Proof"),
            ),
            const Divider(height: 32),
            BlocBuilder<ProofCubit, ProofState>(
              builder: (context, state) {
                if (state is ProofLoading) {
                  return Column(
                    children: [
                      const CircularProgressIndicator(),
                      const SizedBox(height: 8),
                      Text(state.message),
                    ],
                  );
                } else if (state is ProofSuccess) {
                  return Card(
                    color: Colors.green.shade50,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          const Icon(Icons.check_circle, color: Colors.green, size: 48),
                          const SizedBox(height: 8),
                          Text(state.summary, textAlign: TextAlign.center),
                        ],
                      ),
                    ),
                  );
                } else if (state is ProofError) {
                  return Text(
                    "Error: ${state.message}",
                    style: const TextStyle(color: Colors.red),
                  );
                }
                return const Text("Ready to generate proof.");
              },
            ),
          ],
        ),
      ),
    );
  }
}
