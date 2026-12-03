<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*" %>

<%
    request.setCharacterEncoding("UTF-8");

    // Receber os dados do formulário
    String nome = request.getParameter("nome");
    String empresa = request.getParameter("empresa");
    String telefone = request.getParameter("telefone");
    String email = request.getParameter("email");
    String cnpj = request.getParameter("cnpj");

    // Configuração do banco de dados
    String url = "jdbc:mysql://localhost:3306/es_maia";
    String usuario = "esmaia_app";
    String senha = System.getenv("ESMAIA_DB_PASSWORD");

    String mensagem;
    boolean sucesso = false;

    // Validar os campos recebidos
    if (!"POST".equals(request.getMethod())
        || nome == null || nome.trim().isEmpty()
        || empresa == null || empresa.trim().isEmpty()
        || telefone == null || telefone.trim().isEmpty()
        || email == null || !email.contains("@")
        || cnpj == null
        || !cnpj.matches("[0-9A-Za-z]{12}[0-9]{2}")) {

        mensagem = "Preencha todos os campos corretamente.";

    } else {

        // Comando para inserir os dados
        String sql = "INSERT INTO clientes_interessados "
                   + "(cnpj, nome, empresa, telefone, email) "
                   + "VALUES (?, ?, ?, ?, ?)";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Conectar ao banco de dados
            try (Connection conexao =
                     DriverManager.getConnection(url, usuario, senha);

                 PreparedStatement comando =
                     conexao.prepareStatement(sql)) {

                // Preencher os valores do INSERT
                comando.setString(1, cnpj.toUpperCase(java.util.Locale.ROOT));
                comando.setString(2, nome.trim());
                comando.setString(3, empresa.trim());
                comando.setString(4, telefone.trim());
                comando.setString(5, email.trim());

                // Executar o cadastro
                comando.executeUpdate();

                sucesso = true;
                mensagem = "Cadastro realizado com sucesso!";
            }

        } catch (SQLIntegrityConstraintViolationException e) {

            mensagem = "Este CNPJ já está cadastrado.";

        } catch (Exception e) {

            application.log("Erro ao salvar cadastro", e);
            mensagem = "Não foi possível realizar o cadastro.";
        }
    }
%>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ES Maia - Resultado do cadastro</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <header>
        <h2>ES MAIA DISTRIBUIDORA</h2>

        <nav>
            <a href="index.jsp">Home</a>
            <a href="sobre.jsp">Sobre</a>
            <a href="industrias.jsp">Indústrias</a>
            <a href="cadastro.jsp">Seja nosso cliente</a>
        </nav>
    </header>

    <main>
        <div class="card">

            <h1><%= mensagem %></h1>

            <% if (sucesso) { %>

                <p>
                    Obrigado pelo interesse em nossa empresa.
                    Nossa equipe comercial poderá entrar em contato.
                </p>

                <a href="index.jsp" class="botao">
                    Voltar para Home
                </a>

            <% } else { %>

                <p>Confira os dados e tente novamente.</p>

                <a href="cadastro.jsp" class="botao">
                    Voltar ao cadastro
                </a>

            <% } %>

        </div>
    </main>

    <footer>
        ES Maia Distribuidora &copy; 2026
    </footer>

</body>
</html>