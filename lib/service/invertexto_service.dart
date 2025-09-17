import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class InvertextoService {
  final String _token = "21542|cttJH9v8cbcDgXiCK32tmKJ1H2fbuNaI";

  Future<Map<String, dynamic>> convertePorExtenso(String? valor, {String moeda = "BRL",}) async {
    try {
      if (valor == null || valor.isEmpty) {
        throw Exception('Por favor, digite um número.');
      }
      final uri = Uri.parse(
        "https://api.invertexto.com/v1/number-to-words"
        "?token=$_token&number=$valor&language=pt&currency=$moeda",
      );

      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data is Map<String, dynamic> && data.containsKey('error')) {
          throw Exception('Número não encontrado ou inválido.');
        }
        return data;
      } else {
        throw Exception('Erro ao converter o número. Tente novamente.');
      }
    } on SocketException {
      throw Exception('Erro de conexão com a internet.');
    } catch (e) {
      // O 'rethrow' preserva o tipo e o stack trace do erro original.
      rethrow;
    }
  }

  Future<Map<String, dynamic>> buscaCEP(String? valor) async {
    try {
      if (valor == null || valor.isEmpty) {
        throw Exception('Por favor, digite um CEP para a busca.');
      }
      final uri = Uri.parse(
        "https://api.invertexto.com/v1/cep/$valor?token=$_token",
      );
      final response = await http.get(uri);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data is Map<String, dynamic> && data.containsKey('status') && data['status'] == 'not found') {
          throw Exception('CEP não encontrado ou inválido.');
        }
        return data;
      } else {
        throw Exception('Erro ao buscar o CEP. Tente novamente.');
      }
    } on SocketException {
      throw Exception('Erro de conexão com a internet.');
    } catch (e) {
      rethrow;
    }
  }

  Future<Map<String, dynamic>> localizaIP(String? valor) async {
    try {
      if (valor == null || valor.isEmpty) {
        throw Exception('Por favor, digite um IP para a busca.');
      }
      final uri = Uri.parse(
        "https://api.invertexto.com/v1/geoip/$valor?token=$_token",
      );
      final response = await http.get(uri);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data is Map<String, dynamic> && data.containsKey('error')) {
          throw Exception('O IP digitado é inválido ou não foi encontrado.');
        }
        return data;
      } else {
        throw Exception('Erro ao localizar o IP. Tente novamente.');
      }
    } on SocketException {
      throw Exception('Erro de conexão com a internet.');
    } catch (e) {
      rethrow;
    }
  }
}