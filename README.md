# Sistema de Login e Consulta de CEP

Sistema web Java desenvolvido com Servlets e JSP que permite autenticação de usuários e consulta de CEP através da API ViaCEP.

## 🚀 Funcionalidades

- **Sistema de Login**: Autenticação de usuários com validação
- **Consulta de CEP**: Integração com API ViaCEP para buscar informações de endereço
- **Interface Moderna**: Design responsivo com animações em canvas

## 📋 Tecnologias Utilizadas

- **Java**: Linguagem de programação
- **Jakarta Servlet**: Para processamento de requisições HTTP
- **JSP**: Para renderização de páginas web
- **Tomcat 11.0**: Servidor de aplicação
- **ViaCEP API**: API pública para consulta de CEP

## 🛠️ Configuração do Ambiente

### Pré-requisitos

- Java 21 ou superior
- Apache Tomcat 11.0
- Eclipse IDE (opcional)

### Instalação

1. Clone o repositório:
```bash
git clone https://github.com/SEU_USUARIO/meuprojeto.git
cd meuprojeto
```

2. Importe o projeto no Eclipse:
   - File → Import → Existing Projects into Workspace
   - Selecione a pasta do projeto

3. Configure o Tomcat no Eclipse:
   - Adicione o servidor Tomcat 11.0
   - Configure o projeto para usar o Tomcat

4. Execute o projeto:
   - Deploy o projeto no servidor Tomcat
   - Acesse: `http://localhost:8080/meuprojeto/index.jsp`

## 👤 Credenciais de Login

- **Usuário**: `admin`
- **Senha**: `123456`

## 📝 Estrutura do Projeto

```
meuprojeto/
├── src/
│   └── main/
│       ├── java/
│       │   └── com/
│       │       └── meuprojeto/
│       │           └── servlets/
│       │               ├── LoginServlet.java
│       │               └── ConsultaCEPServlet.java
│       └── webapp/
│           ├── index.jsp
│           ├── consultaCEP.jsp
│           └── WEB-INF/
│               └── web.xml
└── README.md
```

## 🔄 Fluxo da Aplicação

1. Acesse a página inicial: `/index.jsp`
2. Faça login com as credenciais
3. Após login bem-sucedido, será redirecionado para `/consultaCEP`
4. Digite um CEP (apenas números, 8 dígitos)
5. Visualize os dados completos do endereço

## 📦 API Utilizada

- **ViaCEP**: https://viacep.com.br/
- Endpoint: `https://viacep.com.br/ws/{cep}/json/`

## 👨‍💻 Autor

[Seu Nome]

## 📄 Licença

Este projeto está sob a licença MIT.

