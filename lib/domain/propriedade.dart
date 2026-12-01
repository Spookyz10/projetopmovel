//KET
class Propriedade {
  //Você precisa usar late porque, no construtor fromJson, as variáveis
  // são preenchidas depois que o objeto começa a ser criado.
  late int id;
  late String urlImage;
  late String filme;
  late String ano;
  late String genero;
  late double nota; // avaliação (pq double?)
  late int favorito; //pagina
  late String sinopse;

  Propriedade({
    required this.urlImage,
    required this.filme,
    required this.ano,
    required this.genero,
    required this.nota,
    required this.favorito,
    required this.sinopse,
  });

  //é nescessario adicionar o id, para enumerar os filmes, tipo uma tabela,
  //posso excluir filmes pelo id dele, mais facil ou modificar
  Propriedade.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    urlImage = json['urlimage'];
    filme = json['filme'];
    ano = json['ano'];
    genero = json['genero'];
    nota = json['nota'];
    favorito = json['favorito'];
    sinopse = json['sinopse'];
  }
}
