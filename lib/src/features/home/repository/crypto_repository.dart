import 'package:archonit/src/constants/coin_cap_key.dart';
import 'package:archonit/src/features/home/repository/crypto_repository_impl.dart';
import 'package:archonit/src/features/home/repository/models/crypto_model.dart';
import 'package:dio/dio.dart';

class CryptoRepository implements CryptoRepositoryImpl {
  final _dio = Dio();

  @override
  Future<List<CryptoModel>> getCryptos(int offset) async {
    try {
      final response = await _dio.get(
        'https://rest.coincap.io/v3/assets',
        queryParameters: {
          'limit': 15,
          'offset': offset,
        },
        options: Options(
          headers: {
            'Authorization': 'Bearer $coinCapKey',
          },
        ),
      );

      final List<dynamic> data = response.data['data'];

      return data
          .map<CryptoModel>((crypto) => CryptoModel.fromMap(crypto))
          .toList();
    } catch (e) {
      throw ('Exception: $e', error: e);
    }
  }
}