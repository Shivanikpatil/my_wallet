import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'credential_cubit.dart';
import 'credential_state.dart';
import '../identity/identity_cubit.dart';
import '../proof/proof_page.dart';

class CredentialPage extends StatefulWidget {
  final String genesisDid;
  const CredentialPage({super.key, required this.genesisDid});

  @override
  State<CredentialPage> createState() => _CredentialPageState();
}

class _CredentialPageState extends State<CredentialPage> {
  final TextEditingController _messageController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadCredentials();
  }

  void _loadCredentials() async {
    final privateKey = await context.read<IdentityCubit>().getPrivateKey();
    if (privateKey != null && mounted) {
      context.read<CredentialCubit>().loadCredentials(
            genesisDid: widget.genesisDid,
            privateKey: privateKey,
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Credentials")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _messageController,
              decoration: const InputDecoration(
                labelText: "Paste iden3comm message",
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
          ),
          ElevatedButton(
            onPressed: () async {
              final privateKey = await context.read<IdentityCubit>().getPrivateKey();
              if (privateKey != null && _messageController.text.isNotEmpty && mounted) {
                context.read<CredentialCubit>().importCredential(
                      message: _messageController.text,
                      genesisDid: widget.genesisDid,
                      privateKey: privateKey,
                    );
                _messageController.clear();
              }
            },
            child: const Text("Import Credential"),
          ),
          const Divider(),
          Expanded(
            child: BlocBuilder<CredentialCubit, CredentialState>(
              builder: (context, state) {
                if (state is CredentialLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is CredentialLoaded) {
                  if (state.credentials.isEmpty) {
                    return const Center(child: Text("No credentials found."));
                  }
                  return ListView.builder(
                    itemCount: state.credentials.length,
                    itemBuilder: (context, index) {
                      final claim = state.credentials[index];
                      return ListTile(
                        title: Text("Type: ${claim.type}"),
                        subtitle: Text("ID: ${claim.id}\nIssuer: ${claim.issuer}"),
                        isThreeLine: true,
                        trailing: IconButton(
                          icon: const Icon(Icons.security),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ProofPage(
                                  genesisDid: widget.genesisDid,
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  );
                } else if (state is CredentialError) {
                  return Center(child: Text("Error: ${state.message}"));
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }
}
