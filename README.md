# Lista Certa (app-lista-certa)

Aplicativo mobile feito em **Flutter + Firebase** para criar e gerenciar listas (inicialmente listas de compras) com persistência em nuvem por usuário.

> **Status atual:** MVP funcional ✅
>
> * Login/Cadastro com **Email/Senha** ✅
> * Login com **Google** ✅
> * CRUD de **listas** no **Cloud Firestore** ✅ (criar/listar/excluir)
> * Persistência e sincronização por usuário ✅

---

## 🎯 Objetivo do projeto

O **Lista Certa** nasce para ir além de “anotar compras”. A visão é permitir que a pessoa:

* Organize listas por **período** (mês/semana) e por **tipo** (alimentar, limpeza, etc.)
* Registre **itens** com preço/quantidade
* Compare listas ao longo do tempo (ex.: **total do mês**, variação de preços)
* Receba alertas do tipo: “este item está mais caro que no mês passado”

Este repositório começa com um MVP simples para validar:
**fluxo de autenticação**, **persistência**, **sincronização** e uma **base de arquitetura**.

---

## ✨ Funcionalidades (MVP atual)

### Autenticação (Firebase Auth)

* Email/Senha
* Google Sign-In

### Listas (Cloud Firestore)

* Criar lista
* Listar listas do usuário (realtime/stream)
* Excluir lista

  * Exclusão em cascata preparada para apagar itens da subcoleção quando existir

---

## 🧱 Stack & Dependências

* Flutter (Material)
* Firebase

  * `firebase_core`
  * `firebase_auth`
  * `cloud_firestore`
* Google Sign-In

  * `google_sign_in`

Versões exatas: `pubspec.yaml`.

---

## 🗃️ Modelo de dados (Firestore)

Estrutura atual (por usuário):

```
/users/{uid}/lists/{listId}
  - name: string
  - createdAt: timestamp
  - updatedAt: timestamp

/users/{uid}/lists/{listId}/items/{itemId}   (planejado)
```

---

## 🧭 Fluxo de telas (visão atual + rascunho)

### Atual (MVP)

* **Auth Gate** (decide Login vs App) baseado em `FirebaseAuth.instance.authStateChanges()`
* **LoginPage** → autentica
* **ListsPage** → lista/cria/exclui listas

### Direcionamento (próximas telas)

* **Tela inicial**: login, Google, “esqueci a senha”, link para cadastro
* **Cadastro**: nome, (endereço — futuro), email/senha, cadastro com Google
* **Esqueci a senha**: envio de reset por email
* **Home**: atalhos (criar lista, minhas listas, itens, gastos)
* **Criar nova lista**: nome, data, tipo
* **Tela da lista [x]**: itens + total
* **Novo item**: nome, tipo/categoria, valor, quantidade
* **Minhas listas**: histórico + total/resumo
* **Consultar itens**: histórico de compras e valores

---

## 🗂️ Estrutura do projeto (atual)

```
lib/
  main.dart
  firebase_options.dart            (local — ver Segurança)
  src/
    auth_service.dart
    login_page.dart
    lists_page.dart
    lists_repository.dart

android/
  app/
    google-services.json           (local — ver Segurança)
    build.gradle.kts

# Recomendado no repo:
README.md
LICENSE
.gitignore
/docs
  ARCHITECTURE.md
  ROADMAP.md
  SECURITY.md
  SETUP_FIREBASE.md
  LINKEDIN.md
```

**Papel dos arquivos principais:**

* `main.dart`: inicializa Firebase e decide Login vs App (Auth Gate)
* `AuthService`: autenticação (email/senha + Google)
* `ListsRepository`: acesso ao Firestore (criar/listar/excluir)
* `ListsPage`: UI de listas (MVP)

---

## ▶️ Como rodar localmente (Windows)

### Pré-requisitos

* Flutter instalado e OK: `flutter doctor`
* Android Studio (SDK + Emulator)
* Emulador Android (ou device com Depuração USB)
* Conta Firebase + projeto criado

### Passo a passo (recomendado)

1. Clone o repositório

```bash
git clone https://github.com/<seu-usuario>/app-lista-certa.git
cd app-lista-certa
```

2. Instale dependências

```bash
flutter pub get
```

3. Configure Firebase (Console)

* **Authentication** → habilite:

  * Email/Password
  * Google
* **Firestore** → crie o banco

  * **Recomendado:** modo produção + regras (ver: `docs/SECURITY.md`)
* **Android** → adicione o **SHA-1** do debug (e depois release) (ver seção abaixo)

4. Gere configs locais (FlutterFire CLI)

```bash
dart pub global activate flutterfire_cli
firebase login
flutterfire configure
```

5. Garanta o arquivo nativo do Android

* Coloque o `google-services.json` em:

  * `android/app/google-services.json`

6. Rode o app

```bash
flutter run
```

---

## 🔐 SHA-1 (debug x release) — o que é e o que fazer

Você **não precisa** entender criptografia aqui; é só “registrar a assinatura” do app no Firebase para o Google Sign-In funcionar corretamente.

### 1) SHA-1 do **Debug** (para rodar local)

No Windows (PowerShell):

```bash
keytool -list -v -alias androiddebugkey -keystore %USERPROFILE%\.android\debug.keystore -storepass android -keypass android
```

Procure por:

* `SHA1:` (copie o valor)

Depois vá no **Firebase Console**:

* Project settings → Your apps → Android app → **SHA certificate fingerprints** → Add fingerprint

### 2) SHA-1 do **Release** (quando publicar)

Quando você gerar um keystore de release (ou usar Play App Signing), você precisará cadastrar o SHA-1 correspondente.

* Se você usa **Play App Signing**, existe um SHA-1 “do Play” que também precisa ser cadastrado.

> **Regra prática:**
>
> * Enquanto está em desenvolvimento: **debug SHA-1**
> * Quando publicar: **release/Play SHA-1**

