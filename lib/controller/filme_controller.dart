import 'package:miniflix/model/filme.dart';
import 'package:miniflix/service/filme_service.dart';

class FilmeController{
  final FilmeService service = FilmeService();
  
  Filme? filmeAtual;
  void trocarParaProximoFilme(){
    filmeAtual = service.proximoFilme();
  }
}