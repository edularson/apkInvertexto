import 'package:apkinvertexto/service/invertexto_service.dart';
import 'package:flutter/material.dart';

class PorExtensoPage extends StatefulWidget {
  const PorExtensoPage({super.key});

  @override
  State<PorExtensoPage> createState() => _PorExtensoPageState();
}

class _PorExtensoPageState extends State<PorExtensoPage> {
  String? campo;
  String? resultado;
  String _moedaSelecionada = "BRL";
  final apiService = InvertextoService();

  final List<Map<String, String>> moedas = [
    {"label": "Real (BRL)", "value": "BRL"},
    {"label": "EUro (EUR)", "value": "EUR"},
    {"label": "Dólar (USD)", "value": "USD"},
    {"label": "Libra (GBP)", "value": "GBP"},
  ];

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
          icon: Icon(Icons.arrow_back, color: Colors.white),
        ),
      ),
      backgroundColor: Colors.black,
      body: Padding(
        padding: EdgeInsets.all(10.0),
        child: Column(
          children: <Widget>[
            TextField(
              decoration: InputDecoration(
                labelText: "Digite um número",
                labelStyle: TextStyle(color: Colors.white),
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
              style: TextStyle(color: Colors.white, fontSize: 18),
              onSubmitted: (value) {
                setState(() {
                  campo = value;
                });
              },
            ),
            SizedBox(height: 10),

            DropdownButtonFormField<String>(
              value: _moedaSelecionada,
              dropdownColor: Colors.black,
              decoration: InputDecoration(
                labelText: "Selecione a moeda",
                labelStyle: TextStyle(color: Colors.white),
                border: OutlineInputBorder(),
              ),
              style: TextStyle(color: Colors.white),
              items: moedas.map((moeda) {
                return DropdownMenuItem<String>(
                  value: moeda["value"],
                  child: Text(moeda["label"]!),
                );
              }).toList(),
              onChanged: (valor) {
                setState(() {
                  _moedaSelecionada = valor!;
                });
              },
            ),
            Expanded(
              child: FutureBuilder(
                future: (campo == null || campo!.isEmpty) ? null : apiService.convertePorExtenso(campo, moeda: _moedaSelecionada),
                builder: (context, snapshot) {
                  switch (snapshot.connectionState) {
                    case ConnectionState.waiting:
                    case ConnectionState.none:
                      return Center(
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
                            'Erro: ${snapshot.error}',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.red,
                              fontSize: 16,
                            ),
                          ),
                        );
                      } else if (snapshot.hasData) {
                        return exibeResultado(context, snapshot);
                      } else {
                        return Container();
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
    String resultadoTexto = snapshot.data["text"] ?? 'Número não encontrado ou inválido.';
    
    if (snapshot.data is Map<String, dynamic> && snapshot.data["text"] == null) {
      resultadoTexto = 'Número não encontrado ou inválido.';
    }

    return Padding(
      padding: EdgeInsets.only(top: 10.0),
      child: Text(
        resultadoTexto,
        style: TextStyle(
          color: (resultadoTexto == 'Número não encontrado ou inválido.') ? Colors.red : Colors.white, 
          fontSize: 18,
        ),
        softWrap: true,
      ),
    );
  }
}