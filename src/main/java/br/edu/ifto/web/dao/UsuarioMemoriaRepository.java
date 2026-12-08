package br.edu.ifto.web.dao;

import br.edu.ifto.web.model.Usuario;

import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

public class UsuarioMemoriaRepository {
    private static final List<Usuario> USUARIOS = new ArrayList<>();

    static {
        USUARIOS.add(new Usuario(1L, "Carlos Lima", "carlos@email.com", "123456"));
        USUARIOS.add(new Usuario(2L, "Ana Beatriz Santos", "ana@email.com", "123456"));
    }

    public Optional<Usuario> autencicar(String email, String senha) {
        if (email == null || senha == null) {
            return Optional.empty();
        }
        return USUARIOS.stream()
                .filter(u -> u.getEmail().equalsIgnoreCase(email.trim()) && u.getSenha().equals(senha))
                .findFirst();
    }
}