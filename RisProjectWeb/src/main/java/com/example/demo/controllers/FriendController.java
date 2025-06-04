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

	// private static final Logger logger =
	// LoggerFactory.getLogger(UserService.class);

	@GetMapping("/list")
	public String listFriends(HttpServletRequest request, Model model) {
		Long userId = (Long) request.getSession().getAttribute("userId");

		System.out.println("friend user Id" + userId);

		// poslati exception da korisnik ne postoji
		if (userId == null) {
			System.out.println("User id je null");
		}

		User user = us.getUserById(userId);
		List<User> friends = fs.getFriendsByUserId(userId);
		// obraditi slucaj kada nema prijatelja
		if (friends.isEmpty()) {
			System.out.println("Lista prijatelja za datog korisnika je prazna");
		}
		List<User> availableUsers = fs.getAvailableUsersForFriendRequest(userId);

		List<Friend> sentRequests = fs.getPendingRequestsSentByUser(userId);
		List<Friend> receivedRequests = fs.getPendingRequestsReceivedByUser(userId);

		System.out.println("SENT REQ");
		// sentRequests.forEach(x -> logger.debug("User: {}", x.getUsername()));

		System.out.println("receivedRequests REQ");
		// receivedRequests.forEach(x -> logger.debug("User: {}", x.getUsername()));

		System.out.println(availableUsers.size());

		model.addAttribute("user", user);
		model.addAttribute("friends", friends);
		model.addAttribute("availableUsers", availableUsers);
		model.addAttribute("sentRequests", sentRequests);
		model.addAttribute("receivedRequests", receivedRequests);

		return "friends";
	}

	@PostMapping("/accept")
	public String acceptRequest(@RequestParam long requestId) {
		return fs.updateStatusRequest(requestId, "accept", 0); // Pozovite servis za prihvatanje zahteva
	}

	@PostMapping("/reject")
	public String rejectRequest(@RequestParam Integer requestId) {
		return fs.updateStatusRequest(requestId, "pending", 1); // Pozovite servis za odbijanje zahteva
	}

	@DeleteMapping("/delete")
	public String deleteRequest(@RequestParam long friendId, HttpServletRequest request) {
		Long userId = (Long) request.getSession().getAttribute("userId");
		System.out.println("FID: " + friendId);
		System.out.println("UID: " + userId);
//		fs.deleteRequest(requestId);
		return "redirect:/friend/list";
	}

	@GetMapping("/remove")
	public String removeFriend(@RequestParam("friendId") Long friendId, HttpServletRequest request) {
		// Friend friend = fr.findById(friendId).orElse(null);
		Long userId = (Long) request.getSession().getAttribute("userId");
		System.out.println("FRIEND: " + friendId + " : USER: " + userId);
		// System.out.println("User ID 1: " + friend.getId() + ", User ID 2: " + userId
		// + ", Status: " + "accept");

		Friend friend = fr.findByUsersAndStatus(userId, friendId, "accept");
		System.out.println("FREENDS ID: " + friend.getId());

		if (friend != null) {
			friend.setIsDeleted(1); // ili promena statusa, zavisno od implementacije
			friend.setStatus("pending"); 
			fr.save(friend);
		}

		return "redirect:/friend/list"; // vraća na stranicu prijatelja
	}
	/*
	 * @Autowired private EntityManager entityManager;
	 * 
	 * public Friend checkFriendship(Long userId1, Long userId2, String status) {
	 * String jpql =
	 * "SELECT f FROM Friend f WHERE ((f.user1.id= :userId1 AND f.user2.id = :userId2) OR (f.user1.id= :userId2 AND f.user2.id = :userId1)) AND f.status= :status AND f.isDeleted = 0"
	 * ; return entityManager.createQuery(jpql, Friend.class)
	 * .setParameter("userId1", userId1) .setParameter("userId2", userId2)
	 * .setParameter("status", status) .getSingleResult(); }
	 */

	@PostMapping("/send-request")
	public String sendFriendRequest(@RequestParam long senderId, @RequestParam long receiverId) {
		System.out.println("Primljen senderId: " + senderId);
		System.out.println("Primljen receiverId: " + receiverId);

//	    model.addAttribute("user", user);	        

		if (fs.sendFriendRequest(senderId, receiverId) == null) {
			return "redirect:/friend/list";
		}
		return "redirect:/friend/list";

	}
}
