 O app realiza autenticação de usuários com Firebase e exibe uma lista de posts de uma API externa (JSONPlaceholder).

Principais Funcionalidades
Login e Cadastro de usuários (Firebase Auth).

Criação de perfil de usuário (Firestore).

Listagem de posts com paginação (API JSONPlaceholder).

Tela de detalhes do post e do autor.

Logout.


#
usuario
-email:teste@teste1.com
-senha:teste@123
#

Como Executar o Projeto
1. Pré-requisitos
Garanta que você tem o Flutter SDK instalado.

2. Rodar o Projeto
Bash

# Clone o repositório
git clone 

# Instale as dependências
flutter pub get

# Execute o gerador de código (necessário para a injeção de dependência)
flutter pub run build_runner build --delete-conflicting-outputs

# Execute o aplicativo
flutter run
Como Rodar os Testes
Bash

# Para testes unitários
flutter test


