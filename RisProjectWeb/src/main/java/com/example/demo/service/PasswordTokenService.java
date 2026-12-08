package com.example.demo.service;



import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.demo.repositories.PasswordTokenRepository;

import model.PasswordToken;
import model.User;

import java.time.LocalDateTime;
import java.util.UUID;

@Service
public class PasswordTokenService {

    private final PasswordTokenRepository tokenRepository;

    public PasswordTokenService(PasswordTokenRepository tokenRepository) {
        this.tokenRepository = tokenRepository;
    }

    // Kreiranje tokena za korisnika
    public PasswordToken createTokenForUser(User user) {
        PasswordToken token = new PasswordToken();
        token.setUser(user);
        token.setToken(UUID.randomUUID().toString());
        token.setExpiryDate(LocalDateTime.now().plusHours(1)); // token važi 1h
        return tokenRepository.save(token);
    }

    public PasswordToken getToken(String token) {
        return tokenRepository.findByToken(token).orElse(null);
    }

    // Provera da li je token istekao
    public boolean isTokenExpired(PasswordToken token) {
        return token.getExpiryDate().isBefore(LocalDateTime.now());
    }
}
