import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'presentation/viewmodels/domain_viewmodel.dart';
import 'presentation/views/home_view.dart';

void main() {
  runApp(const BrasilDomainApp());
}

class BrasilDomainApp extends StatelessWidget {
  const BrasilDomainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<DomainViewModel>(
      create: (_) => DomainViewModel(),
      child: MaterialApp(
        title: 'Consulta Domínios BR',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF009C3B), // verde Brasil
            brightness: Brightness.light,
          ),
        ),
        darkTheme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF009C3B),
            brightness: Brightness.dark,
          ),
        ),
        home: const HomeView(),
      ),
    );
  }
}