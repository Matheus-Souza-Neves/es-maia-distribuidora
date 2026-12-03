<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ES Maia - Cadastro</title>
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
        <h1>Seja nosso cliente</h1>

        <p>
            Preencha o formulário abaixo para que nossa
            equipe comercial possa entrar em contato.
        </p>

        <!-- Formulário de pré-cadastro -->
        <form action="salvarCadastro.jsp" method="post">

            <label for="nome">Nome do responsável</label>
            <input type="text" id="nome" name="nome"
                   maxlength="100" required>

            <label for="empresa">Nome da empresa</label>
            <input type="text" id="empresa" name="empresa"
                   maxlength="150" required>

            <label for="telefone">Telefone / WhatsApp</label>
            <input type="tel" id="telefone" name="telefone"
                   maxlength="20" required>

            <label for="email">E-mail</label>
            <input type="email" id="email" name="email"
                   maxlength="150" required>

            <label for="cnpj">CNPJ</label>
            <input type="text" id="cnpj" name="cnpj"
                   maxlength="14" minlength="14"
                   pattern="[0-9A-Za-z]{12}[0-9]{2}"
                   placeholder="CNPJ sem pontuação" required>

            <!-- Habilitaremos após integrar o banco -->
            <button type="submit" class="botao">
                Enviar cadastro
            </button>

        </form>
    </main>

    <footer>
        ES Maia Distribuidora &copy; 2026
    </footer>

</body>
</html>