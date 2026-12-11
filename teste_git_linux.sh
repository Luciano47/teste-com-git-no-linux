#!/usr/bin/env bash
# Teste de Git no Linux — cria um repositório temporário, faz um commit
# de teste, mostra status e log, e limpa tudo no final.
# Seguro: trabalha só dentro de uma pasta temporária (mktemp -d).
set -euo pipefail

PASTA="$(mktemp -d)"
trap 'rm -rf "$PASTA"' EXIT   # limpa a pasta temporária ao sair, dê certo ou não

echo "=== Teste de Git no Linux ==="
echo "Pasta temporária: $PASTA"
cd "$PASTA"

git init -q
git config user.name "Luciano Alves Bucci"
git config user.email "luciano@example.com"

echo "Olá, Git!" > ola.txt
echo "Meu primeiro commit de teste no Linux." >> ola.txt

echo
echo "--- git status (antes do commit) ---"
git add ola.txt
git status --short

git commit -q -m "Primeiro commit de teste"
echo "Segundo arquivo" > segundo.txt
git add segundo.txt
git commit -q -m "Adiciona segundo arquivo"

echo
echo "--- git log --oneline ---"
git log --oneline

echo
echo "--- git status (depois dos commits) ---"
git status --short --branch

# Autoteste: devem existir exatamente 2 commits e a árvore limpa
TOTAL="$(git rev-list --count HEAD)"
if [ "$TOTAL" -ne 2 ]; then
  echo "FALHOU: esperava 2 commits, achei $TOTAL" >&2
  exit 1
fi
if [ -n "$(git status --porcelain)" ]; then
  echo "FALHOU: árvore de trabalho não está limpa" >&2
  exit 1
fi
echo
echo "Autoteste: OK ✅ (2 commits, árvore limpa, pasta temporária será apagada)"
