import 'package:flutter/material.dart';
import 'package:filmesstreaming/model/filme.dart';

class DetalhesScreen extends StatelessWidget {
  final Filme filme;

  const DetalhesScreen({super.key, required this.filme});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(filme.titulo),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(filme.titulo, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            Text('${filme.categoria} • ${filme.ano} • ${filme.duracao}'),
            const SizedBox(height: 16),
            Text(filme.descricao),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Voltar'),
            ),
          ],
        ),
      ),
    );
  }
}