import 'dart:async';

import 'package:archonit/src/features/home/bloc/crypto_bloc.dart';
import 'package:archonit/src/features/home/presentation/widgets/tile_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();
  Timer? _debounceTimer;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (!mounted) return;
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 100), () {
      if (!mounted) return;

      final cryptoBloc = context.read<CryptoBloc>();
      final state = cryptoBloc.state;

      if (_isAtBottom &&
          state.cryptoBlocStatus != CryptoBlocStatus.loading &&
          !state.hasReachedEnd) {
        cryptoBloc.add(LoadCryptos(offset: state.offsetNumber + 15));
      }
    });
  }

  bool get _isAtBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= maxScroll * 0.85;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<CryptoBloc, CryptoState>(
          builder: (context, state) {
            return ListView.separated(
              controller: _scrollController,
              separatorBuilder: (context, index) => const SizedBox(height: 28),
              itemCount:
                  state.cryptos.length +
                  (state.cryptoBlocStatus == CryptoBlocStatus.loading ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == state.cryptos.length) {
                  return const Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
                final crypto = state.cryptos[index];
                return TileCard(
                  color: crypto.color,
                  symbol: crypto.symbol,
                  price: crypto.price,
                );
              },
            );
          },
        ),
      ),
    );
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }
}
