part of 'crypto_bloc.dart';

enum CryptoBlocStatus { loading, success, failure }

class CryptoState extends Equatable {
  CryptoState({
    this.cryptos = const [],
    this.cryptoBlocStatus = CryptoBlocStatus.loading,
    this.offsetNumber = 0,
    this.exception,
    this.hasReachedEnd = false,
  });

  final List<CryptoModel> cryptos;
  final CryptoBlocStatus cryptoBlocStatus;
  int offsetNumber;
  final Object? exception;
  final bool hasReachedEnd;

  CryptoState copyWith({
    List<CryptoModel>? cryptos,
    CryptoBlocStatus? cryptoBlocStatus,
    int? offsetNumber,
    Object? exception,
    bool? hasReachedEnd,
  }) {
    return CryptoState(
      cryptos: cryptos ?? this.cryptos,
      cryptoBlocStatus: cryptoBlocStatus ?? this.cryptoBlocStatus,
      offsetNumber: offsetNumber ?? this.offsetNumber,
      exception: exception ?? this.exception,
      hasReachedEnd: hasReachedEnd ?? this.hasReachedEnd,
    );
  }

  @override
  List<Object?> get props => [
    cryptos,
    cryptoBlocStatus,
    offsetNumber,
    exception,
    hasReachedEnd,
  ];
}
