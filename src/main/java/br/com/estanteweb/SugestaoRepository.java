package br.com.estanteweb;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

@Repository
public class SugestaoRepository {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    // Lê do banco, o mesmo lugar onde salvar() grava
    public List<Sugestao> listarTodas() {
        String sql = "SELECT nome_cliente, livro_sugerido FROM sugestao ORDER BY id";

        List<Map<String, Object>> linhas = jdbcTemplate.queryForList(sql);

        List<Sugestao> sugestoes = new ArrayList<>();

        for (Map<String, Object> linha : linhas) {
            sugestoes.add(new Sugestao(
                (String) linha.get("nome_cliente"),
                (String) linha.get("livro_sugerido")
            ));
        }

        return sugestoes;
    }

    // Busca com dois filtros opcionais, combinados com AND. Sem nenhum, devolve todas.
    // Mesmo princípio de LivroRepository.buscar: cada "?" entra junto com o seu valor.
    // A condição usa os nomes das COLUNAS (nome_cliente, livro_sugerido), não os atributos Java.
    public List<Sugestao> buscar(String nome, String livro) {

        StringBuilder sql = new StringBuilder(
                "SELECT nome_cliente, livro_sugerido FROM sugestao WHERE 1 = 1");
        List<Object> valores = new ArrayList<>();

        if (nome != null && !nome.isBlank()) {
            sql.append(" AND nome_cliente LIKE ? ESCAPE '!'");
            valores.add("%" + escaparCuringas(nome.trim()) + "%");
        }

        if (livro != null && !livro.isBlank()) {
            sql.append(" AND livro_sugerido LIKE ? ESCAPE '!'");
            valores.add("%" + escaparCuringas(livro.trim()) + "%");
        }

        sql.append(" ORDER BY id");

        List<Map<String, Object>> linhas =
                jdbcTemplate.queryForList(sql.toString(), valores.toArray());

        List<Sugestao> sugestoes = new ArrayList<>();

        for (Map<String, Object> linha : linhas) {
            sugestoes.add(new Sugestao(
                (String) linha.get("nome_cliente"),
                (String) linha.get("livro_sugerido")
            ));
        }

        return sugestoes;
    }

    // No LIKE, % (qualquer sequência) e _ (um caractere qualquer) são curingas.
    // Pondo "!" antes deles, o banco os trata como caracteres comuns (ESCAPE '!').
    // O próprio "!" é escapado primeiro, senão "!%" digitado viraria um % literal sem querer.
    private String escaparCuringas(String termo) {
        return termo
                .replace("!", "!!")
                .replace("%", "!%")
                .replace("_", "!_");
    }

    public int contarSugestoes() {
        Integer total = jdbcTemplate.queryForObject("SELECT COUNT(*) FROM sugestao", Integer.class);
        return total == null ? 0 : total;
    }

    public int salvar(Sugestao sugestao) {
        String sql = "INSERT INTO sugestao (nome_cliente, livro_sugerido) VALUES (?, ?)";

        return jdbcTemplate.update(
            sql,
            sugestao.getNomeCliente(),
            sugestao.getLivroSugerido()
        );
    }
}
