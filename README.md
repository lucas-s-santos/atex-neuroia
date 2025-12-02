# ATEX — NEUROia

Aplicativo de chat assistente para estudos de Biomedicina (projeto da disciplina ATEX).

Resumo
- Nome: **NEUROia**
- Objetivo: assistente para estudantes de Biomedicina, com foco em conteúdo sobre o Sistema Nervoso.
- Estado: re-layout/refatoração do frontend Flutter (implementação em `flutter_atex/`).

Links
- Repositório: https://github.com/lucas-s-santos/atex-neuroia

Recursos principais
- Interface em Flutter com layout responsivo (web / mobile / desktop).
- Chat integrado com modelo generativo (configurado em `lib/chat_screen.dart`).

Como rodar localmente
Pré-requisitos
- Flutter SDK instalado (versão compatível com o projeto)
- Android Studio / Xcode (opcional, para emulação em mobile)

Passos básicos
1. Abra a pasta do projeto:

```powershell
cd path\to\ChatNeuroIA-main\ChatNeuroIA-main\flutter_atex
```

2. Instale dependências:

```powershell
flutter pub get
```

3. Rode no dispositivo desejado (ex.: Chrome / Android):

```powershell
flutter run -d chrome
# ou para Android emulador
flutter run -d <device-id>
```

Observações importantes
- Chave de API: atualmente há uma chave embutida em `lib/chat_screen.dart` (`_apiKey`). Isso não é seguro para repositórios públicos. Recomendo remover a chave do código e usar variáveis de ambiente ou um plugin como `flutter_dotenv`.
- Arquivos binários: o repositório contém alguns arquivos ZIP/artefatos (ex.: `app.zip`, `flutter_atex.zip`) que talvez você queira remover do histórico para reduzir o tamanho do repo.

Contribuição
- Abra uma issue ou envie um PR. Para mudanças locais, crie uma branch com nome descritivo e submeta o PR para revisão.

Licença
- Este repositório não contém uma licença por enquanto. Se quiser, posso adicionar uma `LICENSE` (por exemplo MIT). Diga qual prefere.

Contato
- Autor: Lucas Silva — `lucassilvadossantos2005@gmail.com`
