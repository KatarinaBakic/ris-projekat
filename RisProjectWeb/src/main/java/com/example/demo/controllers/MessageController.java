package com.example.demo.controllers;

import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.example.demo.repositories.MessageRepository;
import com.example.demo.repositories.UserRepository;
import com.example.demo.service.MessageService;
import com.example.demo.service.UserService;

import jakarta.servlet.http.HttpServletRequest;
import model.Message;
import model.User;

@Controller
@RequestMapping("/message/")
public class MessageController {

	@Autowired
	MessageService ms;

	@Autowired
	MessageRepository mr;

	@Autowired
	UserService us;
	
	@Autowired
	UserRepository ur;
	
	@GetMapping("/messages")
	public String viewInbox(@RequestParam(value = "messageType", required = false) String messageType,
			HttpServletRequest request, Model model) {
		Long userId = (Long) request.getSession().getAttribute("userId");
		User user = us.getUserById(userId);
		System.out.println("USER ID: " + userId);
		
		List<Message> sentMessages     = ms.getSentMessagesForUser(user);
		List<Message> receivedMessages = ms.getMessagesForUser(user);
		
		
		model.addAttribute("sentMessages", sentMessages);
		model.addAttribute("receivedMessages", receivedMessages);
		return "messages"; // JSP stranica za inbox
	}

	@GetMapping("/newMessage")
	public String newMessageForm(HttpServletRequest request, Model model) {

		Long senderId = (Long) request.getSession().getAttribute("userId");
		User sender = us.getUserById(senderId);
		//System.out.println("USER ID: " + senderId);

		// Uzimamo sve korisnike osim prijavljenog korisnika
		List<User> allUsers = us.getAllUsers(); // Metoda za preuzimanje svih korisnika
		List<User> recipients = allUsers.stream().filter(user -> user.getId() != sender.getId())
				.collect(Collectors.toList());

		model.addAttribute("recipients", recipients);
		model.addAttribute("sender", sender);

		return "newMessage";
	}

	@PostMapping("/send")
	public String sendMessage(@RequestParam Long recipientId,@RequestParam String title, @RequestParam String content,
			HttpServletRequest request) {
		Long senderId = (Long) request.getSession().getAttribute("userId");
		User sender   = us.getUserById(senderId); 
		User receiver = us.getUserById(recipientId); 

		// Slanje poruke
		ms.sendMessage(sender, receiver, content, title);
	
		return "redirect:/message/messages"; // Preusmeri na inbox nakon slanja
	}
	
	@PostMapping("delete/{messageId}")
	public String deleteMessage(@PathVariable Long messageId, RedirectAttributes redirectAttributes) {
	    if (ms.deleteMessageById(messageId)) {
	        redirectAttributes.addFlashAttribute("successMessage", "Poruka uspešno obrisana!");
	    } else {
	        redirectAttributes.addFlashAttribute("errorMessage", "Greška prilikom brisanja poruke.");
	    }
	    return "redirect:/message/messages"; // ili odgovarajuća stranica
	}
	
	@GetMapping("reply")
	public String newMessage(@RequestParam(required = false) Long receiverId, Model model, HttpServletRequest request) {
		
		Long senderId = (Long) request.getSession().getAttribute("userId");
		List<User> recipients = us.getAllUsers().stream().filter(user -> user.getId() != senderId)
				.collect(Collectors.toList());

		model.addAttribute("recipients", recipients);
		
	    if (receiverId != null) {
	        User receiver = (User) ur.findById(receiverId).get();
	        model.addAttribute("replyTo", receiver);
	        System.out.println("REPLY TO : " + receiver.getId());
	    }
	    return "newMessage"; // JSP stranica za kreiranje poruke
	}


}
