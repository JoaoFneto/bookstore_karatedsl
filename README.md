# Automação da API BookStore com Karate

Este projeto foi desenvolvido como parte de um desafio técnico para automação de testes de API utilizando o framework Karate DSL. O objetivo é validar os principais endpoints da API BookStore, cobrindo cenários de sucesso e erro, como criação e exclusão de usuários, autenticação e operações relacionadas a livros.

Foram utilizadas as tecnologias Java, Maven, Karate DSL e JUnit. Para executar o projeto, é necessário ter Java e Maven instalados. Com o terminal aberto na raiz do projeto, basta executar o comando mvn test.

Após a execução, o Karate gera automaticamente um relatório com os resultados dos testes no caminho target/karate-reports/karate-summary.html.

Os testes estão organizados em features responsáveis pela autenticação, usuários e livros. O token de acesso é gerado automaticamente, os dados são criados de forma dinâmica para evitar conflitos e as validações consideram os códigos de status HTTP e informações retornadas pela API.

Este projeto demonstra uma automação funcional de API com Karate DSL, aplicando boas práticas de organização, reutilização de código e validações essenciais.
