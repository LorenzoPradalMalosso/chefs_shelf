# Chef's Shelf

Chef's Shelf é um aplicativo Flutter para Android que permite encontrar receitas na TheMealDB e montar um caderno pessoal sincronizado pelo Firebase.

## Recursos

- Cadastro, login e logout com e-mail e senha.
- Login com uma conta Google.
- Busca de receitas por nome.
- Visualização de imagem, categoria, origem, tags, ingredientes e instruções.
- Salvamento de receitas no Cloud Firestore.
- Consulta e exclusão das receitas pertencentes ao usuário autenticado.
- Regras de segurança que impedem o acesso ao caderno de outra conta.

## Tecnologias

- Flutter e Dart
- Firebase Authentication
- Cloud Firestore
- Google Sign-In
- HTTP
- TheMealDB

## Estrutura

```text
lib/
  Models/       Estrutura dos dados das receitas
  Services/     Integração com API, Firebase e autenticação
  Controllers/  Coordenação entre serviços e interface
  Views/        Telas e componentes visuais
  main.dart     Inicialização e navegação principal
```

## Pré-requisitos

- Flutter SDK instalado.
- Android SDK configurado.
- Projeto Firebase criado e associado ao aplicativo Android.
- Cloud Firestore habilitado.
- Authentication com e-mail/senha e Google habilitados.
- O SHA-1/SHA-256 do aplicativo configurado no Firebase para login com Google.

## Configuração

1. Instale as dependências:

   ```bash
   flutter pub get
   ```

2. Confirme o arquivo `lib/firebase_options.dart` gerado pelo FlutterFire.

3. Confirme o `google-services.json` em:

   ```text
   android/app/google-services.json
   ```

4. Implante as regras do Firestore:

   ```bash
   firebase deploy --only firestore:rules
   ```

5. Execute no Android:

   ```bash
   flutter run
   ```

## Dados no Firestore

Cada usuário possui seus documentos em:

```text
users/{uid}/recipes/{recipeId}
```

Cada receita usa o identificador da TheMealDB como `recipeId` e possui os campos `id`, `title`, `imagePath`, `category`, `area`, `tags`, `ingredients` e `instructions`.

## Segurança

As regras em `firestore.rules` permitem leitura e gravação somente quando o usuário autenticado coincide com o `uid` presente no caminho do documento.

## Validação

Execute a análise estática e os testes disponíveis com:

```bash
flutter analyze
flutter test
```
