Consulta de Domínios .BR

Aplicativo mobile desenvolvido em Flutter e Dart para consulta de domínios brasileiros (.br) utilizando a BrasilAPI.
Tecnologias utilizadas

Flutter e Dart
Dio para consumo da API
Provider para gerenciamento de estado
Arquitetura MVVM

Como executar
Clone o repositório, entre na pasta do projeto e execute os comandos abaixo:
flutter pub get
flutter run

Como usar
Abra o aplicativo, digite um domínio no campo de busca como por exemplo google.com.br e toque no botão Buscar. O app irá exibir as informações do domínio como status, data de expiração, hosts e sugestões de domínios disponíveis. As últimas 10 buscas ficam salvas no histórico e podem ser tocadas para repetir a consulta.
Estrutura do projeto
O projeto segue a arquitetura MVVM dividida nas camadas core, data e presentation. A camada core contém constantes e utilitários. A camada data contém o model e o repository responsável pela comunicação com a API. A camada presentation contém o viewmodel com toda a lógica de negócio e as views com os widgets de interface.

API utilizada
BrasilAPI — Registro BR
https://brasilapi.com.br/api/registrobr/v1/{domain}