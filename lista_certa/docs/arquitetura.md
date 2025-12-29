# Arquitetura (atual) — Lista Certa

Este documento descreve a estrutura do MVP e as decisões para manter o projeto simples e evolutivo.

## Visão geral

- `main.dart`
  - Inicializa Firebase
  - Faz o “Auth Gate” (Login vs App)
- `src/auth_service.dart`
  - Centraliza autenticação:
    - Email/Senha
    - Google Sign-In
- `src/lists_repository.dart`
  - Centraliza acesso ao Firestore (listas por usuário)
- `src/lists_page.dart`
  - UI do MVP: lista/criação/exclusão

## Modelo de dados

- `/users/{uid}/lists/{listId}`
  - `name` (string)
  - `createdAt` (serverTimestamp)
  - `updatedAt` (serverTimestamp)

Subcoleção prevista:
- `/users/{uid}/lists/{listId}/items/{itemId}`

## Próximos passos de arquitetura

- Separar Login e Cadastro (telas e responsabilidades)
- Camada de “domain/models” (List, Item) para não trafegar Map cru
- Validação e atualização de `updatedAt` em alterações
- Melhorar DI/estado (Provider/Riverpod) quando crescer
