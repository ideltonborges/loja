package br.edu.ifto.web.dao;

import br.edu.ifto.web.model.Produto;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

public class ProdutoMemoriaRepository {
    private static final List<Produto> PRODUTOS = new ArrayList<>();

    static {
        PRODUTOS.add(new Produto(1L, "Notebook", "Notebook de alta performance com processador rápido e tela full HD.", new BigDecimal("3500.00")));
        PRODUTOS.add(new Produto(2L, "Mouse", "Mouse óptico ergonômico e sem fio.", new BigDecimal("80.00")));
        PRODUTOS.add(new Produto(3L, "Teclado Mecânico", "Teclado mecânico RGB com switches de alta durabilidade.", new BigDecimal("250.00")));
        PRODUTOS.add(new Produto(4L, "Monitor", "Monitor ultrawide de 29 polegadas com painel IPS.", new BigDecimal("1200.00")));
        PRODUTOS.add(new Produto(5L, "Headset", "Headset surround 7.1 com isolamento acústico.", new BigDecimal("180.00")));
    }

    public List<Produto> findAll() {
        return new ArrayList<>(PRODUTOS);
    }

    public Optional<Produto> findById(Long id) {
        return PRODUTOS.stream()
                .filter(p -> p.getId().equals(id))
                .findFirst();
    }
}