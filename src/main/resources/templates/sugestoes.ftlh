<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Sugestões - EstanteWeb</title>
</head>
<body>

    <h1>Sugestões de livros</h1>

    <#-- Consulta: GET, e os termos vão na URL (?nome=...&livro=...) -->
    <form method="get" action="/sugestoes">
        <input type="text" name="nome" value="${nome!}" placeholder="Nome do cliente">
        <input type="text" name="livro" value="${livro!}" placeholder="Livro sugerido">
        <button type="submit">Buscar</button>
    </form>

    <#assign temNome = (nome!"")?trim?has_content>
    <#assign temLivro = (livro!"")?trim?has_content>
    <#assign buscou = temNome || temLivro>

    <#-- Descrição dos filtros usados, ex.: cliente "ana" e livro "duna" -->
    <#assign filtros><#if temNome>cliente "${nome}"</#if><#if temNome && temLivro> e </#if><#if temLivro>livro "${livro}"</#if></#assign>

    <#if sugestoes?size == 0 && buscou>
        <p>Nenhuma sugestão encontrada para ${filtros}.</p>
        <p><a href="/sugestoes">Ver todas as sugestões</a></p>
    <#elseif sugestoes?size == 0>
        <p>Nenhuma sugestão recebida no momento.</p>
    <#else>
        <p>
            <#if sugestoes?size == 1>1 sugestão encontrada<#else>${sugestoes?size} sugestões encontradas</#if><#if buscou> para ${filtros}</#if>.
        </p>
        <ul>
        <#list sugestoes as sugestao>
            <li>${sugestao.nomeCliente} sugeriu: ${sugestao.livroSugerido}</li>
        </#list>
        </ul>
    </#if>

</body>
</html>
