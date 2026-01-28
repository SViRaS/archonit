part of 'crypto_bloc.dart';

sealed class CryptoEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadCryptos extends CryptoEvent {
  LoadCryptos({this.offset = 0});
  final int offset;

  @override
  List<Object?> get props => [offset];
}
