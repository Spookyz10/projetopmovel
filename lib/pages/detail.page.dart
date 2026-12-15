//KET
import 'package:project_c/domain/propriedade.dart'; // dados do filme
import 'package:flutter/material.dart'; // funcionalidades do flutter
import 'package:google_maps_flutter/google_maps_flutter.dart'; // permite usarmos o mapa dentro do app
import 'package:project_c/pages/map_page.dart'; //temos um botão que chamará a mappage

class DetailPage extends StatefulWidget { //cria a classe DetailPage, aqui ela recebe os marcadores
  Propriedade propriedade; //aq são três atributos que nossa DetailPage precisará receber
  LatLng location; //recebe a coordenada q será utilizada para posicionar a câmera inicialmente no mapa.
  Set<Marker> markers; //set pq ele n permite elementos repetidos, por isso set e n List

  //construtor, cria o objeto e inicializa
  DetailPage({
    super.key,
    required this.propriedade, //required pq é obrigatório
    required this.location,
    required this.markers});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

  class _DetailPageState extends State<DetailPage>{ //classe responsavel por construir a interface e acessa oa dados
  Propriedade get propriedade => widget.propriedade; //widget.propriedade vai acessar o objeto dos filmes que o construtor recebeu, o get vai facilitar esse acesso.

  @override
    Widget build(BuildContext context) { //build constroi a interface, build.context fornece informações sobre a posição desse widget.
    return Scaffold( //retorna a estrutura básica da tela
      body: ListView( //permite colocar varios dados e deixar a tela rolavel
        children: [ //varias crianças/elementos.
          Stack( //vamos colocar umelemento sobre o outro.
          children: [
            Container( //vai dizer onde ficará o map.
          height: 400, //altura/dimensões
          child: GoogleMap( //uma criança só, o maps.
              markers: widget.markers, //vai exibir os marcadores recebidos pela primeira classe.
              mapType: MapType.normal, //estilo visual do map
              initialCameraPosition: CameraPosition( //define a posição inicial da câmera.
                target: widget.location, //coordenada geografica para onde a camera deve apontar iniciamente, que é a localização atual do úsuario
                zoom: 14,
              ),
            ),
          ),

                Positioned(
                  left: 16, // 16px da esquerda.
                  top: 16, //16px do topo.
                    child: IconButton( //será um botão
                      onPressed: () { //quando o úsuario clicar no botão...
                        Navigator.pop(context); //fecha a tela atual e abre a tela anterior
    },
                      icon: Icon(
                        Icons.arrow_back_ios, //icone de voltar
                        color: Colors.white, //cor dele
                        size: 32,
                      ),
                    ),
                  ),
                ],
              ),

          SizedBox(height: 24), //cria um espaço vertical
          Column(
            children: [
              Text(propriedade.filme,
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.w600, // deixa a fonte mais grossa, com destaque
              ),
              ),

              SizedBox(height: 8),
              Text(
                '${propriedade.ano} - ${propriedade.genero}',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black54,
                ),
              ),

              SizedBox(height: 8),
              Text(
                'Avaliação: ${propriedade.nota} estrelas',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black54,
                ),
              ),

              SizedBox(height: 16),
              Text(
                propriedade.sinopse,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black87,
                ),
              ),

              //processo contrario do navigator.pop
              SizedBox(height: 24),
              ElevatedButton( //cria o botão visualmente
                onPressed: () { //torna ele clicável
                  Navigator.push( //navigator é responsavel pela navegação entre as telas
                    context,
                    MaterialPageRoute( //cria a rota de navegação
                      builder: (context) => const MapPage(),
                    ),
                  );
                },
                child: Text('Ver mapa completo'),
              ),
            ]
          ),
            ],
          ),
        );
      }
  }