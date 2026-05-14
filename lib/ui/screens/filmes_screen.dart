import 'package:flutter/material.dart';
import 'package:filmesstreaming/model/filme.dart';
import 'package:filmesstreaming/repository/filme_repository.dart';
import 'package:filmesstreaming/ui/screens/detalhes_screen.dart';

class FilmesScreen extends StatefulWidget {
  const FilmesScreen({super.key});

  @override
  State<FilmesScreen> createState() => _FilmesScreenState();
}

class _FilmesScreenState extends State<FilmesScreen> {
  late List<Filme> filmesState;
  String categoriaSelecionada = 'Todos';

  @override
  void initState() {
    super.initState();
    filmesState = getAllFilmes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Filmes & Streaming')),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
        child: SizedBox(
          width: double.infinity,
          height: double.infinity,
          child: Column(
            children: [
              SizedBox(
                height: 56,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  itemCount: categorias.length,
                  separatorBuilder: (__, _) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final cat = categorias[index];
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          categoriaSelecionada = cat;
                          filmesState = cat == 'Todos'
                              ? getAllFilmes()
                              : getFilmesByCategoria(cat);
                        });
                      },
                      child: Chip(
                        label: Text(cat),
                        backgroundColor: cat == categoriaSelecionada
                            ? Theme.of(context).colorScheme.primary
                            : null,
                        labelStyle: TextStyle(
                          color: cat == categoriaSelecionada
                              ? Colors.white
                              : null,
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: filmesState.isEmpty
                    ? const Center(child: Text('Nenhum filme encontrado'))
                    : ListView.builder(
                        itemCount: filmesState.length,
                        itemBuilder: (context, index) {
                          final filme = filmesState[index];
                          return ListTile(
                            title: Text(filme.titulo),
                            subtitle: Text('${filme.categoria} • ${filme.ano}'),
                            trailing: const Icon(Icons.chevron_right),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => DetalhesScreen(filme: filme),
                                ),
                              );
                            },
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
