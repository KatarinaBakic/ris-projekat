package com.example.demo.service;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.demo.repositories.UserRepository;

import jakarta.validation.Valid;
import jakarta.validation.constraints.Email;
import model.User;

@Service
public class UserService {

	@Autowired
	UserRepository ur;
	
	public List<User> getUsers(){
		return ur.findAll();
	}

	public User createUser(User user) {
		System.out.println(user.getUsername());
		System.out.println(user.getPassword().length());
		//nije unesen username exception
		if(user.getUsername().isEmpty()) {
			return null;
		}

		//nije dobar password exception
		if(user.getPassword().isEmpty() || user.getPassword().length()<8) {
			 return null; 
		}
		
		//dodati proveru da li je forma emaila
		if(user.getEmail().isEmpty()) {
			return null;
		}
		
		User newUser = new User();
	
		newUser.setUsername(user.getUsername());
		newUser.setPassword(user.getPassword());
		newUser.setEmail(user.getEmail());
		
		newUser.setFirstName(user.getFirstName());
		newUser.setLastName(user.getLastName());
		newUser.setRole("ROLE_USER");
		newUser.setIsActive(1);
//		System.out.println(newUser);
		// TODO Auto-generated method stub
		return ur.save(newUser);
//		return null;
	}
	
	

	public User getUserByUsernameAndPassword(String username, String password) {
		User user = ur.findByUsernameAndPassword(username, password);
		
		return user;
	}

	public User getUserById(Long userId) {
		return (User) ur.findById(userId).get();
	}
/*
	public User findUserById(Integer userId) {

		return ur.findById(userId);
	}
	*/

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
}
