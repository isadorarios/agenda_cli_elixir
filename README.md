# Agenda CLI - Elixir

Este projeto é uma aplicação de linha de comando (CLI) desenvolvida em Elixir para gerenciamento de contatos. O trabalho foca na aplicação de conceitos de Programação Funcional, como imutabilidade, funções puras e recursão de cauda.

## 🚀 Requisitos do Projeto

- **Organização Modular**: Separado em `AgendaCli` (UI/Loop), `AgendaCli.Contacts` (Lógica) e `AgendaCli.Store` (Persistência).
- **Persistência**: Armazenamento automático em arquivo `contacts.json`.
- **Recursão de Cauda**: Loop principal implementado sem o uso de bibliotecas externas de repetição.
- **Serialização**: Utilização da biblioteca `Jason`.

## 🛠️ Instalação e Execução

### 1. Instalar dependências
Certifique-se de ter o Elixir instalado em seu sistema. No diretório do projeto, execute:
```bash
mix deps.get