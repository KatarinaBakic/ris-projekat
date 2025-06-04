package com.example.demo.repositories;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import model.Message;
import model.User;

public interface MessageRepository extends JpaRepository<Message, Integer>{

	@Query("Select m from Message m where m.isDeleted=0 and m.user2 =:sender order by m.timestamp desc")
	List<Message> findByUser2(User sender);

	@Query("Select m from Message m where m.isDeleted=0 and m.user1 =:receiver order by m.timestamp desc")
	List<Message> findByUser1(User receiver);

	Optional<Message> findById(Long messageId);

}
