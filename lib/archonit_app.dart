import 'package:archonit/src/features/home/bloc/crypto_bloc.dart';
import 'package:archonit/src/features/home/presentation/pages/home_page.dart';
import 'package:archonit/src/features/home/repository/crypto_repository.dart';
import 'package:archonit/src/features/home/repository/crypto_repository_impl.dart';
import 'package:archonit/src/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ArchonitApp extends StatelessWidget {
  const ArchonitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<CryptoRepositoryImpl>(
      create: (context) => CryptoRepository(),
      child: BlocProvider(
        create: (context) => CryptoBloc(
          cryptoRepositoryImpl: context.read<CryptoRepositoryImpl>(),
        )..add(LoadCryptos()),
        child: MaterialApp(theme: themeData(), home: const HomePage()),
      ),
    );
  }
}
