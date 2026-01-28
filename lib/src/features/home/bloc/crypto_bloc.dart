import 'package:archonit/src/features/home/repository/crypto_repository_impl.dart';
import 'package:archonit/src/features/home/repository/models/crypto_model.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'crypto_event.dart';
part 'crypto_state.dart';

class CryptoBloc extends Bloc<CryptoEvent, CryptoState> {
  CryptoBloc({required this.cryptoRepositoryImpl}) : super(CryptoState()) {
    on<LoadCryptos>(_loadCryptos);
  }

  final CryptoRepositoryImpl cryptoRepositoryImpl;

  void _loadCryptos(LoadCryptos event, Emitter<CryptoState> emit) async {
    emit(state.copyWith(cryptoBlocStatus: CryptoBlocStatus.loading));

    try {
      final newCryptos = await cryptoRepositoryImpl.getCryptos(event.offset);
      final hasReachedEnd = newCryptos.isEmpty || newCryptos.length < 15;
      final newList = [...state.cryptos, ...newCryptos];

      emit(
        state.copyWith(
          cryptoBlocStatus: CryptoBlocStatus.success,
          cryptos: newList,
          offsetNumber: event.offset,
          hasReachedEnd: hasReachedEnd,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          cryptoBlocStatus: CryptoBlocStatus.failure,
          exception: e,
        ),
      );
    }
  }
}
