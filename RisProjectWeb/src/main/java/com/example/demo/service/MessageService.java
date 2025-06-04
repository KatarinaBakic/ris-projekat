package com.example.demo.service;

import java.sql.Timestamp;
import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.demo.repositories.MessageRepository;

import model.Message;
import model.User;

@Service
public class MessageService {

	@Autowired 
	MessageRepository mr;
	
	public Message sendMessage(User sender, User receiver, String content, String title) {
        Message message = new Message();
        message.setUser1(receiver); // Primaoc
        message.setUser2(sender); // Pošiljalac
        message.setContent(content);
        message.setTitle(title);
  
        return mr.save(message);
    }
	
    public List<Message> getMessagesForUser(User receiver) {
        return mr.findByUser1(receiver); // Primljene poruke za korisnika
    }

    public List<Message> getSentMessagesForUser(User sender) {
        return mr.findByUser2(sender); // Poslate poruke od korisnika
    }

	public boolean deleteMessageById(Long messageId) {
		Message message = mr.findById(messageId).get();
	    if (message != null) {
	        message.setIsDeleted(-1); // Ili direktno obrišite poruku
	        mr.save(message);
	        
	        return true;
	    }
	    return false;
	}

}
