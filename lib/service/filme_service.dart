import 'dart:math';

import 'package:miniflix/model/filme.dart';

class FilmeService {
  final List<Filme> filmes = [
    Filme(
      id: 1, 
      titulo: "Interestelar",
      nota: 9.5, 
      genero: "Ficção Científica", 
      descricao: "Uma jornada épica através do espaço e do tempo.",
    ),
    Filme(
      id: 2, 
      titulo: "Batman Begins",
      nota: 8.7, 
      genero: "Ação", 
      descricao: "A origem do cavaleiro das trevas.",
    ),
    Filme(
      id: 3, 
      titulo: "Toy Story",
      nota: 8.9, 
      genero: "Animação", 
      descricao: "Brinquedos ganham vida quando ninguém está olhando.",
    ),
    Filme(
      id: 4, 
      titulo: "Vingadores",
      nota: 8.5, 
      genero: "Super-herói", 
      descricao: "Os maiores heróis da Terra unidos contra ameaças globais.",
    ),
    Filme(
      id: 5, 
      titulo: "Jurassic Park",
      nota: 8.8, 
      genero: "Aventura", 
      descricao: "Dinossauros recriados geneticamente em um parque temático.",
    ),
    Filme(
      id: 6, 
      titulo: "O Senhor dos Anéis",
      nota: 9.4, 
      genero: "Fantasia", 
      descricao: "Uma jornada para destruir o anel do poder.",
    ),
    Filme(
      id: 7, 
      titulo: "Homem-Aranha",
      nota: 8.3, 
      genero: "Ação", 
      descricao: "Um jovem herói tentando equilibrar vida e responsabilidades.",
    ),
    Filme(
      id: 8, 
      titulo: "Divertida Mente",
      nota: 8.6, 
      genero: "Animação", 
      descricao: "As emoções controlando a mente de uma garota.",
    ),
    Filme(
      id: 9, 
      titulo: "Matrix",
      nota: 9.0, 
      genero: "Ficção Científica", 
      descricao: "A realidade pode não ser o que parece.",
    ),
    Filme(
      id: 10, 
      titulo: "Shrek",
      nota: 8.1, 
      genero: "Comédia", 
      descricao: "Um ogro embarca em uma aventura inesperada.",
    ),
  ];

  Filme proximoFilme(){
    final random = Random();
    
    return filmes[random.nextInt(filmes.length)];
  }
}