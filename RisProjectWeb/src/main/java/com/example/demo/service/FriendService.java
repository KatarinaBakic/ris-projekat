package com.example.demo.service;

import java.sql.Timestamp;
import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.demo.repositories.FriendRepository;
import com.example.demo.repositories.UserRepository;

import model.Friend;
import model.User;

@Service
public class FriendService {

	@Autowired
	FriendRepository fr;

	@Autowired
	UserRepository ur;

	public List<Friend> getPendingRequestsSentByUser(long userId) {
		List<Friend> listUsers = fr.findSentRequestFriendsByUserId(userId, "pending");

		return listUsers;
	}

	public List<Friend> getPendingRequestsReceivedByUser(long userId) {
		List<Friend> listUsers = fr.findReceivedRequestFriendsByUserId(userId, "pending");
		
		return listUsers;
	}

	public Friend sendFriendRequest(long userId, long friendId) {
		User user1 = ur.findById(userId).get();
		User user2 = ur.findById(friendId).get();

		if (ur.findById(userId).isEmpty() || ur.findById(friendId).isEmpty()) {
			throw new RuntimeException("One of the users does not exist");
		}

		Friend existingFriend = fr.findByUser1AndUser2(user1, user2);
		if (existingFriend != null) {
			existingFriend.setIsDeleted(0);
			existingFriend.setStatus("pending");
			existingFriend.setCreatedAt(new Timestamp(System.currentTimeMillis()));

			return fr.save(existingFriend);
		} else {
			Friend friend = new Friend();

			friend.setUser1(user1); // Postavi User1 (ko šalje zahtev)
			friend.setUser2(user2); // Postavi User2 (prima zahteva)
			friend.setCreatedAt(new Timestamp(System.currentTimeMillis()));
			friend.setIsDeleted(0);
			friend.setStatus("pending");

			return fr.save(friend);
		}
	}

	public List<User> getFriendsByUserId(Long userId) {
		List<User> friends = fr.findFriendsByUserId(userId, "accept");
		
		return friends;
	}

	public List<User> getAvailableUsersForFriendRequest(Long currentUserId) {
		return fr.findAvailableUsersForFriendRequest(currentUserId);
	}

	public String updateStatusRequest(long requestId, String status, Integer delete) {
		Optional<Friend> optionalFriend = fr.findById(requestId);
		if (optionalFriend.isPresent()) {
			Friend friend = optionalFriend.get();
			friend.setStatus(status);
			friend.setIsDeleted(delete);
			friend.setCreatedAt(new Timestamp(System.currentTimeMillis()));

			fr.save(friend);
			return "redirect:/friend/list";
		} else {
			return "Ne postoji trazeni zahtev!";
		}
	}	
}
