import 'package:polygonid_flutter_sdk/sdk/polygon_id_sdk.dart';
import 'package:polygonid_flutter_sdk/identity/entities/private_identity_entity.dart';
import 'package:polygonid_flutter_sdk/iden3comm/entities/iden3_message_entity.dart';
import 'package:polygonid_flutter_sdk/credential/entities/claim_entity.dart';
import 'package:polygonid_flutter_sdk/proof/entities/download_info_entity.dart';
import 'package:polygonid_flutter_sdk/sdk/entities/env_entity.dart';
import 'package:polygonid_flutter_sdk/common/domain/entities/filter_entity.dart';
import 'package:logger/logger.dart';

class PolygonIdRepository {
  final PolygonIdSdk _sdk = PolygonIdSdk.I;
  final Logger _logger = Logger();

  Future<void> init(EnvEntity env) async {
    try {
      await PolygonIdSdk.init(env: env);
      _logger.i("Polygon ID SDK Initialized with env: ${env.network}");
    } catch (e) {
      _logger.e("Failed to initialize SDK: $e");
      rethrow;
    }
  }

  Future<PrivateIdentityEntity> addIdentity({String? password}) async {
    try {
      final identity = await _sdk.identity.addIdentity(password: password);
      _logger.i("Identity created: ${identity.did}");
      return identity;
    } catch (e) {
      _logger.e("Error adding identity: $e");
      rethrow;
    }
  }

  Future<String> getDidIdentifier({
    required String privateKey,
    required String blockchain,
    required String network,
  }) async {
    try {
      return await _sdk.identity.getDidIdentifier(
        privateKey: privateKey,
        blockchain: blockchain,
        network: network,
      );
    } catch (e) {
      _logger.e("Error getting DID identifier: $e");
      rethrow;
    }
  }

  Stream<DownloadInfoEntity> downloadCircuits() {
    return _sdk.proof.initCircuitsDownloadAndGetInfoStream;
  }

  Future<bool> isCircuitsDownloaded() async {
    return await _sdk.proof.isAlreadyDownloadedCircuitsFromServer();
  }

  Future<Iden3MessageEntity> parseIden3Message(String message) async {
    try {
      return await _sdk.iden3comm.getIden3Message(message: message);
    } catch (e) {
      _logger.e("Error parsing iden3 message: $e");
      rethrow;
    }
  }

  Future<void> fetchAndSaveCredential({
    required String message,
    required String genesisDid,
    required String privateKey,
  }) async {
    try {
      // Assuming fetchAndSaveClaims is the method to use for iden3comm credential offers
      // The prompt mentions building CredentialRequestEntity, but usually the SDK handles this internally if we pass the message.
      // Checking typical SDK flow: parse message -> fetchAndSaveClaims
      await _sdk.iden3comm.fetchAndSaveClaims(
        message: message,
        genesisDid: genesisDid,
        privateKey: privateKey,
      );
      _logger.i("Credential fetched and saved.");
    } catch (e) {
      _logger.e("Error fetching/saving credential: $e");
      rethrow;
    }
  }

  Future<List<ClaimEntity>> getCredentials({
    required String genesisDid,
    required String privateKey,
    List<FilterEntity>? filters,
  }) async {
    try {
      return await _sdk.credential.getClaims(
        genesisDid: genesisDid,
        privateKey: privateKey,
        filters: filters,
      );
    } catch (e) {
      _logger.e("Error getting credentials: $e");
      rethrow;
    }
  }

  Future<void> generateProof({
    required Iden3MessageEntity message,
    required String genesisDid,
    required String privateKey,
  }) async {
    try {
      // The actual method might be getProof or generateProof depending on the version.
      // Based on prompt: PolygonIdSdk.I.proof.generateProof(...)
      await _sdk.proof.generateProof(
        iden3message: message,
        genesisDid: genesisDid,
        privateKey: privateKey,
      );
      _logger.i("Proof generated successfully.");
    } catch (e) {
      _logger.e("Error generating proof: $e");
      rethrow;
    }
  }
}
