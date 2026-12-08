package com.example.demo.controllers;

import java.sql.Timestamp;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.repository.query.Param;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import com.example.demo.repositories.FriendRepository;
import com.example.demo.service.FriendService;
import com.example.demo.service.UserService;

import jakarta.persistence.EntityManager;
import jakarta.servlet.http.HttpServletRequest;
import model.Friend;
import model.User;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

@Controller
@RequestMapping("/friend/")
public class FriendController {

	@Autowired
	FriendService fs;

	@Autowired
	UserService us;

	@Autowired
	FriendRepository fr;

	@GetMapping("/pending/sent/{userId}")
	public List<Friend> getPendingRequestsSentByUser(@PathVariable long userId) {
		return fs.getPendingRequestsSentByUser(userId);
	}

	@GetMapping("/pending/received/{userId}")
	public List<Friend> getPendingRequestsReceivedByUser(@PathVariable long userId) {
		return fs.getPendingRequestsReceivedByUser(userId);
	}

	@GetMapping("/list")
	public String listFriends(HttpServletRequest request, Model model) {
		Long userId = (Long) request.getSession().getAttribute("userId");

		if (userId == null) {
	        return "login"; 
		}

		User user = us.getUserById(userId);
		List<User> friends = fs.getFriendsByUserId(userId);
		
		List<User> availableUsers = fs.getAvailableUsersForFriendRequest(userId);

		List<Friend> sentRequests = fs.getPendingRequestsSentByUser(userId);
		List<Friend> receivedRequests = fs.getPendingRequestsReceivedByUser(userId);

		model.addAttribute("user", user);
		model.addAttribute("friends", friends);
		model.addAttribute("availableUsers", availableUsers);
		model.addAttribute("sentRequests", sentRequests);
		model.addAttribute("receivedRequests", receivedRequests);

		return "friends";
	}

	@PostMapping("/accept")
	public String acceptRequest(@RequestParam long requestId) {
		return fs.updateStatusRequest(requestId, "accept", 0); // Pozivamo servis za prihvatanje zahteva
	}

	@PostMapping("/reject")
	public String rejectRequest(@RequestParam Integer requestId) {
		return fs.updateStatusRequest(requestId, "pending", 1); // Pozivamo servis za odbijanje zahteva
	}

	@GetMapping("/remove")
	public String removeFriend(@RequestParam("friendId") Long friendId, HttpServletRequest request) {
		
		Long userId = (Long) request.getSession().getAttribute("userId");
		if (userId == null) {
	        return "login"; 
		}
		Friend friend = fr.findByUsersAndStatus(userId, friendId, "accept");
		if (friend != null) {
			friend.setIsDeleted(1); // ili promena statusa, zavisno od implementacije
			friend.setStatus("pending"); 
			fr.save(friend);
		}

		return "redirect:/friend/list"; // vraća na stranicu prijatelja
	}

	@PostMapping("/send-request")
	public String sendFriendRequest(@RequestParam long senderId, @RequestParam long receiverId) {      
		if (fs.sendFriendRequest(senderId, receiverId) == null) {
			return "redirect:/friend/list";
		}
		
		return "redirect:/friend/list";
	}
	
	//APLIKACIJE:
	
	@GetMapping("/api/pending/sent/{userId}")
	@ResponseBody 
	public ResponseEntity<List<Friend>> getPendingRequestsSentByUserApp(@PathVariable long userId) {
	    List<Friend> list = fs.getPendingRequestsSentByUser(userId);
	    return new ResponseEntity<>(list, HttpStatus.OK);
	}

	@GetMapping("/api/pending/received/{userId}")
	@ResponseBody
	public List<Friend> getPendingRequestsReceivedByUserApp(@PathVariable long userId) {
	    return fs.getPendingRequestsReceivedByUser(userId);
	}

	@GetMapping("/api/list/{userId}")
	@ResponseBody
	public List<User> getFriendsForApi(@PathVariable long userId) {
	    return fs.getFriendsByUserId(userId);
	}

	@GetMapping("/api/available/{userId}")
	@ResponseBody
	public List<User> getAvailableUsersForApp(@PathVariable long userId) {
	    return fs.getAvailableUsersForFriendRequest(userId);
	}
	
	@PostMapping("/api/send-request")
	@ResponseBody
	public ResponseEntity<String> sendFriendRequestApi(@RequestParam long senderId, @RequestParam long receiverId) {
	    Friend f = fs.sendFriendRequest(senderId, receiverId);
	    if (f != null) {
	        return new ResponseEntity<>("Request sent successfully", HttpStatus.OK);
	    } else {
	        return new ResponseEntity<>("Failed to send request", HttpStatus.BAD_REQUEST);
	    }
	}
	
	@PostMapping("/api/accept")
	@ResponseBody
	public ResponseEntity<String> acceptRequestApi(@RequestParam long requestId) {
	    fs.updateStatusRequest(requestId, "accept", 0);
	    return new ResponseEntity<>("Request accepted", HttpStatus.OK);
	}
	
	@PostMapping("/api/reject")
	@ResponseBody
	public ResponseEntity<String> rejectRequestApi(@RequestParam long requestId) {
	    fs.updateStatusRequest(requestId, "pending", 1); // 1 označava isDeleted
	    return new ResponseEntity<>("Request rejected", HttpStatus.OK);
	}
	
	@PostMapping("/api/remove")
	@ResponseBody
	public ResponseEntity<String> removeFriendApi(@RequestParam long requestId) {
	    // Koristimo tvoj repository da obrišemo/deaktiviramo vezu
	    // Pretpostavljam da requestId koji šalješ iz Androida odgovara ID-u u tabeli friends
	    Friend friend = fr.findById(requestId).orElse(null);
	    if (friend != null) {
	        friend.setIsDeleted(1);
	        friend.setStatus("removed"); // Možeš staviti status koji želiš
	        fr.save(friend);
	        return new ResponseEntity<>("Successfully removed", HttpStatus.OK);
	    }
	    return new ResponseEntity<>("Friendship not found", HttpStatus.NOT_FOUND);
	}
	
	@PostMapping("/api/remove-friendship")
	@ResponseBody
	public ResponseEntity<String> removeActiveFriend(@RequestParam long userId, @RequestParam long friendId) {
	    // Koristimo tvoju postojeću metodu iz repozitorijuma
	    Friend friend = fr.findByUsersAndStatus(userId, friendId, "accept");
	    
	    // Ako nije našao u jednom smeru, možda je u drugom (zavisi kako puniš bazu)
	    if (friend == null) {
	        friend = fr.findByUsersAndStatus(friendId, userId, "accept");
	    }

	    if (friend != null) {
	        friend.setIsDeleted(1);
	        friend.setStatus("removed");
	        fr.save(friend);
	        return new ResponseEntity<>("Obrisano", HttpStatus.OK);
	    }
	    return new ResponseEntity<>("Prijateljstvo nije pronađeno", HttpStatus.NOT_FOUND);
	}
}
