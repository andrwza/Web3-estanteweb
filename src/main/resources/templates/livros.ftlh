<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Acervo - EstanteWeb</title>
</head>
<body>
    <h1>EstanteWeb</h1>

    <#-- Consulta não altera nada no servidor: usa GET, e o termo vai na URL (?q=...) -->
    <form method="get" action="/livros/html">
        <input type="text" name="q" value="${q!}" placeholder="Título">
        <input type="text" name="autor" value="${autor!}" placeholder="Autor">
        <button type="submit">Buscar</button>
    </form>

    <#assign temTitulo = (q!"")?trim?has_content>
    <#assign temAutor = (autor!"")?trim?has_content>
    <#assign buscou = temTitulo || temAutor>

    <#-- Descrição dos filtros usados, ex.: título "casa" e autor "ana" -->
    <#assign filtros><#if temTitulo>título "${q}"</#if><#if temTitulo && temAutor> e </#if><#if temAutor>autor "${autor}"</#if></#assign>

    <#if livros?size == 0 && buscou>
        <p>Nenhum livro encontrado para ${filtros}.</p>
        <p><a href="/livros/html">Ver o acervo completo</a></p>
    <#elseif livros?size == 0>
        <p>Nenhum livro no acervo no momento.</p>
    <#else>
        <p>
            <#if livros?size == 1>1 livro encontrado<#else>${livros?size} livros encontrados</#if><#if buscou> para ${filtros}</#if>.
        </p>
        <ul>
        <#list livros as livro>
            <li>${livro.titulo}, de ${livro.autor} (R$ ${livro.preco?c})
                — <a href="/livros/${livro.id?c}">Detalhes</a>
                <#if usuarioLogado??>
                | <a href="/livros/${livro.id?c}/editar">Editar</a>
                <form method="post" action="/livros/${livro.id?c}/remover" style="display:inline"
                      onsubmit="return confirm('Remover este livro do acervo? Essa ação não pode ser desfeita.');">
                    | <button type="submit">Remover</button>
                </form>
                </#if>
            </li>
        </#list>
        </ul>
    </#if>

</body>
</html>
