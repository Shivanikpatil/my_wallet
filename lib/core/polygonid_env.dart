import 'package:polygonid_flutter_sdk/sdk/entities/env_entity.dart';

class PolygonIdEnv {
  static EnvEntity amoy = EnvEntity(
    blockchain: 'polygon',
    network: 'amoy',
    web3Url: 'https://rpc-amoy.polygon.technology/', // You might want to use a more stable RPC or --dart-define
    idStateContract: '0x1a4cC30f24035827083430018283E822d641B752', // Example for Amoy
    pushUrl: 'https://push-staging.polygonid.com/api/v1',
  );
}
