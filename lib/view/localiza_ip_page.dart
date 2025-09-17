import 'package:flutter/material.dart';
import 'package:apkinvertexto/service/invertexto_service.dart';

class LocalizaIpPage extends StatefulWidget {
  const LocalizaIpPage({super.key});

  @override
  State<LocalizaIpPage> createState() => _LocalizaIpPageState();
}

class _LocalizaIpPageState extends State<LocalizaIpPage> {
  String? campo;
  final apiService = InvertextoService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/imgs/logo.png',
              fit: BoxFit.contain,
              height: 40,
            ),
          ],
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back, color: Colors.white),
        ),
      ),
      backgroundColor: Colors.black,
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: <Widget>[
            TextField(
              decoration: const InputDecoration(
                labelText: "Digite um IP",
                labelStyle: TextStyle(color: Colors.white),
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.numberWithOptions(),
              style: const TextStyle(color: Colors.white, fontSize: 18),
              onSubmitted: (value) {
                setState(() {
                  campo = value;
                });
              },
            ),
            Expanded(
              child: FutureBuilder(
                future: campo == null || campo!.isEmpty ? null : apiService.localizaIP(campo),
                builder: (context, snapshot) {
                  switch (snapshot.connectionState) {
                    case ConnectionState.waiting:
                    case ConnectionState.none:
                      return const Center(
                        child: CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.white,
                          ),
                          strokeWidth: 8.0,
                        ),
                      );
                    default:
                      if (snapshot.hasError) {
                        return Center(
                          child: Text(
                            "Erro: ${snapshot.error}",
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.red,
                              fontSize: 16,
                            ),
                          ),
                        );
                      } else if (snapshot.hasData) {
                        return exibeResultado(context, snapshot);
                      } else {
                        return const SizedBox.shrink();
                      }
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget exibeResultado(BuildContext context, AsyncSnapshot snapshot) {
    final dados = snapshot.data as Map<String, dynamic>;

    if (dados.containsKey("error") || dados["ip"] == null) {
      return Center(
        child: Text(
          "O IP digitado é inválido ou não foi encontrado.",
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.red,
            fontSize: 16,
          ),
        ),
      );
    }
    
    return Padding(
      padding: const EdgeInsets.only(top: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          textoInfo("IP: ${dados["ip"] ?? "Não encontrado"}"),
          textoInfo("Cidade: ${dados["city"] ?? "Não encontrado"}"),
          textoInfo("Estado: ${dados["state"] ?? "Não encontrado"}"),
          textoInfo(
            "Código do Estado: ${dados["state_code"] ?? "Não encontrado"}",
          ),
          textoInfo("País: ${dados["country"] ?? "Não encontrado"}"),
          textoInfo(
            "Código do País: ${dados["country_code"] ?? "Não encontrado"}",
          ),
          textoInfo("Continente: ${dados["continent"] ?? "Não encontrado"}"),
          textoInfo("Fuso Horário: ${dados["time_zone"] ?? "Não encontrado"}"),
          textoInfo("Latitude: ${dados["latitude"] ?? "Não encontrado"}"),
          textoInfo("Longitude: ${dados["longitude"] ?? "Não encontrado"}"),
        ],
      ),
    );
  }

  Widget textoInfo(String texto) {
    return Text(
      texto,
      style: const TextStyle(color: Colors.white, fontSize: 18),
    );
  }
}