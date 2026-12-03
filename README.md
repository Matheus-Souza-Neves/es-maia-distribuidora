# E S Maia Distribuidora

## Sobre o projeto

Site institucional desenvolvido para um projeto acadêmico,
com o objetivo de apresentar a E S Maia Distribuidora,
suas indústrias parceiras e facilitar o pré-cadastro de clientes.

## Funcionalidades

- Página inicial.
- Página Quem Somos.
- Página de indústrias.
- Formulário de pré-cadastro.
- Integração com MySQL.
- Bloqueio de CNPJ duplicado.

## Tecnologias utilizadas

- HTML5
- CSS3
- Java
- JSP
- JDBC
- MySQL
- Apache Tomcat

## Banco de dados

Banco: es_maia

Tabela: clientes_interessados

Chave primária: CNPJ

## Como executar

1. Instalar o Java JDK 21.
2. Instalar o Apache Tomcat 10.1.
3. Instalar o MySQL Server.
4. Abrir o arquivo banco/database.sql.
5. Substituir a senha de exemplo por uma senha própria.
6. Executar o script SQL como administrador do MySQL.
7. Colocar a pasta es-maia dentro de webapps do Tomcat.
8. Configurar a senha do banco e iniciar o Tomcat pelo CMD:

```cmd
set "ESMAIA_DB_PASSWORD=SUA_SENHA"
set "CATALINA_HOME=C:\tomcat"
cd /d C:\tomcat\bin
catalina.bat run
```

9. Acessar http://localhost:8080/es-maia/

## Resultado esperado

Melhorar a apresentação comercial da distribuidora
e facilitar a captação de potenciais clientes.

## Observações

Projeto desenvolvido para fins acadêmicos.
O formulário valida o formato do CNPJ, sem consultar
a Receita Federal ou verificar seus dígitos verificadores.
Não utilizar dados reais nos testes.