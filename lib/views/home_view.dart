import 'package:flutter/material.dart';
import 'package:miniflix/controller/filme_controller.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final controller = FilmeController();
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff5f6fa),
      appBar: AppBar(    
        title: Row(spacing: 15,children: [Icon(Icons.live_tv), Text("Mini Flix")]) ,
        centerTitle: false,
        backgroundColor: Colors.grey,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.live_tv, size: 100,),
              SizedBox(height: 25,),
              Text(
                controller.filmeAtual?.titulo ?? '?',
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 25,),
              Row(mainAxisAlignment: MainAxisAlignment.center, spacing: 50, children: [
                Row(
                  spacing: 5,
                  children: [Icon(Icons.star_border_sharp, size: 18,), Text((controller.filmeAtual?.nota.toString() ?? "Nota")),]
                ),
                Text(controller.filmeAtual?.genero ?? "Genêro")]
                ),
                Padding(padding: EdgeInsetsGeometry.symmetric(horizontal: 60), child: Text(style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500 ),
                  textAlign: TextAlign.center, controller.filmeAtual?.descricao ?? "Descrição"),
                  ),
                  SizedBox(height: 20,),
                  FilledButton(onPressed: () {
                    setState(() {
                      controller.trocarParaProximoFilme();
                    });
                  }, child: Text("Próximo filme"), style: FilledButton.styleFrom(backgroundColor: Colors.grey),)
              ], 
          ),
        ),
      ),
    );
  }
}

