//O banco de dados serve apenas para criar as tabelas e
// gerenciar as versões dos dados (onUpgrades).

import 'dart:async';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DBHelper {
  Future<Database> initDB() async {
    String path = await getDatabasesPath();
    String dbPath = join(path, 'busca.db');

    return await openDatabase(
      dbPath,
      version: 6,
      onCreate: onCreateDB,
      onUpgrade: (db, oldVersion, newVersion) async {
        await db.execute('DROP TABLE IF EXISTS HISTORICO');
        await db.execute('DROP TABLE IF EXISTS POPULAR');
        await db.execute('DROP TABLE IF EXISTS USUARIO');
        await db.execute('DROP TABLE IF EXISTS PROPRIEDADE');
        await db.execute('DROP TABLE IF EXISTS CONFIGURACAO');
        await db.execute('DROP TABLE IF EXISTS ASSISTIR_MAIS_TARDE');
        await onCreateDB(db, newVersion);
      },
    );
  }

  FutureOr<void> onCreateDB(Database db, int version) async {
    //SYLVIA.
    await db.execute('''CREATE TABLE HISTORICO (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      termo TEXT NOT NULL
    );''');

    await db.execute(
      "INSERT INTO HISTORICO (termo) VALUES ('Cidade de Deus');",
    );
    await db.execute(
      "INSERT INTO HISTORICO (termo) VALUES ('Tropa de Elite');",
    );

    //SYLVIA.
    await db.execute('''CREATE TABLE POPULAR (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      titulo TEXT NOT NULL
    );''');

    await db.execute("INSERT INTO POPULAR (titulo) VALUES ('Bacurau');");
    await db.execute("INSERT INTO POPULAR (titulo) VALUES ('Carandiru');");
    await db.execute("INSERT INTO POPULAR (titulo) VALUES ('Agente Secreto');");
    await db.execute(
      "INSERT INTO POPULAR (titulo) VALUES ('O Auto da Compadecida');",
    );

    /*KET DATABASE*/
    await db.execute('''CREATE TABLE USUARIO (
      user TEXT,
      password REAL
      );
      ''');

    await db.execute(
      "INSERT INTO USUARIO (user, password) VALUES ('Laryssa', 123);",
    );

    await db.execute('''CREATE TABLE PROPRIEDADE (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      urlimage TEXT,
      filme TEXT,
      ano TEXT,
      genero TEXT,
      nota REAL,
      favorito INTEGER,
      sinopse TEXT
    );''');

    await db.execute(
      "INSERT INTO PROPRIEDADE (urlimage, filme, ano, genero, nota, favorito, sinopse) VALUES ('assets/AbrilDespedacado.png', 'Abril Despedaçado', '2001', 'Drama', 4, 1, 'Acompanha o jovem Tonho (Rodrigo Santoro) no sertão brasileiro de 1910, obrigado pelo pai (José Dumont) a vingar a morte do irmão mais velho em uma sangrenta disputa de terras entre as famílias Breves e Ferreira.');",
    );
    await db.execute(
      "INSERT INTO PROPRIEDADE (urlimage, filme, ano, genero, nota, favorito, sinopse) VALUES ('assets/AHoraDaEstrela.png', 'A Hora da Estrela', '1985', 'Drama', 5, 1, 'Acompanha Macabéa, uma jovem nordestina pobre e ingênua que tenta sobreviver na metrópole trabalhando como datilógrafa e vivendo em uma pensão precária.');",
    );
    await db.execute(
      "INSERT INTO PROPRIEDADE (urlimage, filme, ano, genero, nota, favorito, sinopse) VALUES ('assets/AMulherDeTodos.png', 'A Mulher de Todos', '1969', 'Comédia / Drama', 3, 0,'Acompanha as aventuras de Ângela Carne e Osso (Helena Ignez), uma mulher sedutora, irreverente e insaciável.');",
    );
    await db.execute(
      "INSERT INTO PROPRIEDADE (urlimage, filme, ano, genero, nota, favorito, sinopse) VALUES ('assets/ByeByeBrasil.png', 'Bye Bye Brasil', '1979', 'Drama / Aventura', 4, 1, 'É um road movie que acompanha a Caravana Rolidei, um grupo de artistas ambulantes que percorre o interior do Brasil em um caminhão colorido.');",
    );
    await db.execute(
      "INSERT INTO PROPRIEDADE (urlimage, filme, ano, genero, nota, favorito, sinopse) VALUES ('assets/CentralDoBrasil.png', 'Central do Brasil', '1998', 'Drama', 5, 0, 'Acompanha a jornada de Dora, uma ex-professora amargurada que escreve cartas para analfabetos na estação ferroviária do Rio de Janeiro, e de Josué, um menino de nove anos que perde a mãe e parte com ela pelo sertão nordestino em busca do pai que nunca conheceu.');",
    );
    await db.execute(
      "INSERT INTO PROPRIEDADE (urlimage, filme, ano, genero, nota, favorito, sinopse) VALUES ('assets/CidadeDeDeus.png', 'Cidade de Deus', '2002', 'Drama / Crime', 5, 1, 'Acompanha o crescimento do crime organizado e do tráfico de drogas na favela homônima do Rio de Janeiro, entre o final dos anos 1960 e o início dos anos 1980.');",
    );
    await db.execute(
      "INSERT INTO PROPRIEDADE (urlimage, filme, ano, genero, nota, favorito, sinopse) VALUES ('assets/OAutoDaCompadecida.png', 'O Auto da Compadecida', '2000', 'Comédia / Drama', 4, 1,'Acompanha as aventuras de João Grilo e Chicó no sertão da Paraíba.');",
    );
    await db.execute(
      "INSERT INTO PROPRIEDADE (urlimage, filme, ano, genero, nota, favorito, sinopse) VALUES ('assets/OCangaceiro.png', 'O Cangaceiro', '1953', 'Drama / Faroeste', 3, 0,'É um clássico do cinema brasileiro e vencedor do prêmio de melhor filme de aventura no Festival de Cannes.');",
    );

    //ÁLVARO.
    await db.execute('''CREATE TABLE CONFIGURACAO (
      chave TEXT PRIMARY KEY,
      valor INTEGER NOT NULL
    );''');

    await db.execute(
      "INSERT INTO CONFIGURACAO (chave, valor) VALUES ('full_screen', 0);",
    );
    await db.execute(
      "INSERT INTO CONFIGURACAO (chave, valor) VALUES ('notificacoes', 0);",
    );

    //BRUNO CÉSAR.
    await db.execute('''CREATE TABLE ASSISTIR_MAIS_TARDE (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      titulo TEXT NOT NULL UNIQUE
    );''');
  }
}
//1 é favorito, 0 filme não favorito