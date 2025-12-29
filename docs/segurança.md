# Segurança — Lista Certa

## O que NÃO deve ir pro GitHub

- `android/app/google-services.json`
- `lib/firebase_options.dart`
- `ios/Runner/GoogleService-Info.plist`
- keystores (`.jks`, `.keystore`, `key.properties`)

Motivo: esses arquivos facilitam uso indevido do seu projeto e expõem IDs internos e configurações.

## Firestore Rules (produção)

- Sempre restringir por UID.
- Nunca deixar regra aberta do tipo:
  - `allow read, write: if true;`

## Checklist antes de tornar público

- [ ] Rules do Firestore restringindo por UID
- [ ] `.gitignore` protegendo arquivos Firebase
- [ ] `git status` sem arquivos sensíveis
- [ ] Sem chaves/IDs em README/prints
- [ ] SHA-1 debug registrado no Firebase (para dev)
- [ ] SHA-1 release registrado (quando for publicar)

## Como verificar se está tudo limpo

```bash
git status
git grep -n "AIza" .
git grep -n "googleusercontent" .
