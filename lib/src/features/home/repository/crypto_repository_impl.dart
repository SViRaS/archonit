import 'package:archonit/src/features/home/repository/models/crypto_model.dart';

abstract class CryptoRepositoryImpl {
  Future<List<CryptoModel>> getCryptos(int offset);
}