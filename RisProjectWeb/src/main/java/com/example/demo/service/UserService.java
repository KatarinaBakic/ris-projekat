package com.example.demo.service;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.stereotype.Service;
import org.springframework.ui.Model;

import com.example.demo.repositories.PasswordTokenRepository;
import com.example.demo.repositories.UserRepository;

import jakarta.validation.Valid;
import jakarta.validation.constraints.Email;
import model.PasswordToken;
import model.User;

@Service
public class UserService {

	@Autowired
	UserRepository ur;
	
	@Autowired
	PasswordTokenRepository ptr;
	
	@Autowired
	EmailService es;
	
	public List<User> getUsers(){
		return ur.findAll();
	}

	public User createUser(User user) {
	
		if(user.getUsername().isEmpty()) {
			throw new IllegalArgumentException("Korisničko ime je obavezno.");
		}

		if(user.getPassword().isEmpty() || user.getPassword().length()<8) {
			throw new IllegalArgumentException("Lozinka mora imati najmanje 8 karaktera.");
		}
		
		if(user.getEmail().isEmpty()) {
			throw new IllegalArgumentException("Email adresa je obavezna.");
		}
		
		if(user.getFirstName().isEmpty() || user.getLastName().isEmpty()) {
			throw new IllegalArgumentException("Ime i prezime korisnika su obavezna polja.");
		}
		
		
		if(ur.findByEmail(user.getEmail()) != null ) {
			throw new IllegalArgumentException("Korisnik sa navedenom email adresom vec postoji.");
		}
		
		if(ur.findByUsername(user.getUsername()) != null ) {
			throw new IllegalArgumentException("Korisnik za navedenim korisnickim imenom vec postoji");
		}
		
		User newUser = new User();
	
		newUser.setUsername(user.getUsername());
		newUser.setPassword(user.getPassword());
		newUser.setEmail(user.getEmail());
		
		newUser.setFirstName(user.getFirstName());
		newUser.setLastName(user.getLastName());
		newUser.setRole("ROLE_USER");
		newUser.setIsActive(1);
		
		return ur.save(newUser);
	}
	
	

	public User getUserByUsernameAndPassword(String username, String password) {
		User user = ur.findByUsernameAndPassword(username, password);
		
		return user;
	}

	public User getUserById(Long userId) {
		return (User) ur.findById(userId).get();
	}

	public List<User> getAllUsers() {
		return ur.findAll();
	}

	public User updateUser(User user) {
        return ur.save(user);
    }

	public User findUserByEmailAndUsername(String email, String username) {
		// TODO Auto-generated method stub
		return null;
	}
	
	// Kreiramo token i šaljemo email za reset lozinke
    public boolean sendPasswordResetLink(String email, String appUrl) {
        User user = ur.findByEmail(email);
        if (user == null) {
            return false; // email nije registrovan
        }

        // Generišemo jedinstveni token
        String token = UUID.randomUUID().toString();

        PasswordToken prt = new PasswordToken();
        prt.setToken(token);
        prt.setUser(user);
        prt.setExpiryDate(LocalDateTime.now().plusHours(1)); // token važi 1h
        ptr.save(prt);

        String resetUrl = appUrl + "/users/resetPassword?token=" + token;

        return es.passwordReset(user, resetUrl);
    }

    // Validacija tokena
    public User validatePasswordResetToken(String token) {
    	Optional<PasswordToken> passToken = ptr.findByToken(token);
        if (passToken.isEmpty() || passToken.get().getExpiryDate().isBefore(LocalDateTime.now())) {
            return null; // token nije validan
        }
        return passToken.get().getUser();
    }

    public void updatePassword(User user, String newPassword) {
        user.setPassword(newPassword); 
        ur.save(user);
    }
    
    public String validatePasswordChange(String password, String password2, User user) {
        if (password != null && !password.isEmpty() && password2 != null && !password2.isEmpty()) {
            if (password.length() < 8) {
                return "Šifra mora imati najmanje 8 karaktera!";
            } else if (!password.equals(password2)) {
                return "Šifre se ne poklapaju! Molimo Vas pokušajte ponovo!";
            } else {
                user.setPassword(password);
                return null; // znači da je sve u redu
            }
        } else if (password != null && !password.isEmpty()) {
            if (password2 == null || password2.isEmpty()) {
                return "Šifre se ne poklapaju! Molimo Vas pokušajte ponovo!";
            }
        } else if (password2 != null && !password2.isEmpty()) {
            return "Šifre se ne poklapaju! Molimo Vas pokušajte ponovo!";
        }
        return null; 
    }

}
