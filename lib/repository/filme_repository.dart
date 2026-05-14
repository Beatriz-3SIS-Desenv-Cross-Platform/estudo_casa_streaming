import 'package:filmesstreaming/model/filme.dart';

const List<String> categorias = [
  'Todos', 'Ação', 'Drama', 'Comédia', 'Terror',
  'Ficção Científica', 'Animação', 'Documentário', 'Romance', 'Suspense',
];

const List<Filme> filmes = [
  Filme(id: 1, titulo: 'Duna', categoria: 'Ficção Científica',
    descricao: 'Paul Atreides lidera tribos nativas para recuperar o planeta mais precioso do universo.',
    ano: '2021', duracao: '2h 35min'),
  Filme(id: 2, titulo: 'Parasita', categoria: 'Drama',
    descricao: 'Uma família pobre infiltra-se na vida de uma família rica com consequências imprevisíveis.',
    ano: '2019', duracao: '2h 12min'),
  Filme(id: 3, titulo: 'Interestelar', categoria: 'Ficção Científica',
    descricao: 'Astronautas viajam pelo espaço em busca de um novo lar para a humanidade.',
    ano: '2014', duracao: '2h 49min'),
];

List<Filme> getAllFilmes() => filmes;

List<Filme> getFilmesByCategoria(String categoria) =>
    filmes.where((f) => f.categoria == categoria).toList();