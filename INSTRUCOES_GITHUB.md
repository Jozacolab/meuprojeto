# 📚 Instruções para Enviar Projeto ao GitHub

## Pré-requisitos

1. **Instalar Git** (se ainda não tiver):
   - Baixe em: https://git-scm.com/download/win
   - Instale seguindo o assistente
   - Reinicie o terminal/Eclipse após instalar

2. **Criar conta no GitHub** (se ainda não tiver):
   - Acesse: https://github.com
   - Crie uma conta gratuita

## 📝 Passo a Passo

### 1. Criar Repositório no GitHub

1. Acesse: https://github.com
2. Clique no botão **"+"** no canto superior direito
3. Selecione **"New repository"**
4. Preencha:
   - **Repository name**: `meuprojeto` (ou o nome que preferir)
   - **Description**: "Sistema de Login e Consulta de CEP em Java"
   - Selecione **Public** ou **Private**
   - **NÃO marque** "Initialize this repository with a README" (já temos um)
5. Clique em **"Create repository"**

### 2. Configurar Git Localmente

Abra o **Git Bash** ou **PowerShell** na pasta do projeto e execute:

```bash
# Navegar até a pasta do projeto (se ainda não estiver lá)
cd C:\Users\jozac\eclipse-workspace\meuprojeto

# Inicializar repositório Git
git init

# Configurar nome e email (se ainda não tiver configurado)
git config --global user.name "Seu Nome"
git config --global user.email "seu.email@exemplo.com"

# Adicionar todos os arquivos
git add .

# Fazer o primeiro commit
git commit -m "Initial commit: Sistema de Login e Consulta de CEP"

# Adicionar o repositório remoto do GitHub
# SUBSTITUA SEU_USUARIO pelo seu nome de usuário do GitHub
git remote add origin https://github.com/SEU_USUARIO/meuprojeto.git

# Enviar para o GitHub
git branch -M main
git push -u origin main
```

### 3. Se for a Primeira Vez Usando GitHub no Seu Computador

O GitHub pode pedir autenticação. Você tem duas opções:

**Opção A - Personal Access Token (Recomendado)**:
1. Acesse: https://github.com/settings/tokens
2. Clique em **"Generate new token" → "Generate new token (classic)"**
3. Dê um nome (ex: "meuprojeto")
4. Marque a opção **"repo"** (full control)
5. Clique em **"Generate token"**
6. **Copie o token** (você só verá ele uma vez!)
7. Ao fazer `git push`, use o token como senha

**Opção B - GitHub CLI**:
```bash
# Instalar GitHub CLI
# Baixe em: https://cli.github.com/
gh auth login
```

### 4. Comandos Úteis para Futuras Atualizações

```bash
# Ver status dos arquivos
git status

# Adicionar arquivos modificados
git add .

# Fazer commit
git commit -m "Descrição das mudanças"

# Enviar para o GitHub
git push
```

## ⚠️ Nota Importante

O arquivo `.gitignore` foi criado para não enviar arquivos desnecessários como:
- Arquivos compilados (.class)
- Configurações do Eclipse (.metadata, .settings)
- Arquivos temporários

Apenas o código-fonte será enviado ao GitHub.

## 🆘 Problemas Comuns

**Erro: "fatal: remote origin already exists"**
```bash
git remote remove origin
git remote add origin https://github.com/SEU_USUARIO/meuprojeto.git
```

**Erro: "authentication failed"**
- Verifique se o token ou senha estão corretos
- Use Personal Access Token em vez de senha

**Esqueceu de criar o repositório no GitHub?**
- Crie primeiro no GitHub, depois execute os comandos Git

## ✅ Verificação

Após enviar, acesse:
`https://github.com/SEU_USUARIO/meuprojeto`

Você deve ver todos os arquivos do projeto lá!

