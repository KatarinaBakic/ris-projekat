package com.example.demo.repositories;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import model.Friend;
import model.User;

public interface FriendRepository extends JpaRepository<Friend, Long> {

	// Metoda za pronalaženje prijateljstava korisnika sa datim userId-om
	@Query("Select f.user2 from Friend f where f.user1.id = :userId AND f.isDeleted = 0 AND f.status=\"accept\" ")
	List<User> findAllFriendsByUserId(@Param("userId") Long userId);

	
	//PROVERITI UPITE
	@Query("Select f from Friend f where f.user2.id = :userId AND f.isDeleted = 0 AND f.status= :requestValue ")
	List<Friend> findReceivedRequestFriendsByUserId(@Param("userId") Long userId, String requestValue);

	@Query("Select f from Friend f where f.user1.id = :userId AND f.isDeleted = 0 AND f.status= :requestValue ")
	List<Friend> findSentRequestFriendsByUserId (@Param("userId") Long userId, String requestValue);
	
	
	// Ovaj upit koristi User entitet (pod pretpostavkom da u bazi postoji tabela
	// users koja sadrži sve korisnike).
	// U WHERE uslovu proveravamo da korisnik nije već prijatelj sa korisnikom iz
	// userId,
	// niti je zahtev za prijateljstvo u statusu čekanja (tj. isDeleted = 0 označava
	// aktivno prijateljstvo).
/*
	@Query("SELECT u FROM User u WHERE u.id != :userId AND u.id NOT IN "
			+ "(SELECT f.id.friendId FROM Friend f WHERE f.id.userId = :userId AND f.isDeleted = 0)")
			
			@Query("SELECT u FROM User u WHERE u.id != :userId")
	List<User> findAvailableUsersForFriendRequest(@Param("userId") Long userId);

	*/
	@Query("SELECT u FROM User u WHERE u.id != :userId AND u.id NOT IN "
		       + "(SELECT f.user2.id FROM Friend f WHERE f.user1.id = :userId AND f.isDeleted = 0) "
		       + "AND u.id NOT IN "
		       + "(SELECT f.user1.id FROM Friend f WHERE f.user2.id = :userId AND f.isDeleted = 0)")

	List<User> findAvailableUsersForFriendRequest(@Param("userId") Long userId);

/*
	@Query("SELECT f.user2 FROM Friend f WHERE f.user1.id = :userId AND f.status = :status AND f.isDeleted = 0")
	List<User> findFriendsByUserId(Long userId, String status);
*/
	
	@Query("SELECT f.user2 FROM Friend f WHERE f.user1.id = :userId AND f.status = :status AND f.isDeleted = 0 " +
		       "UNION ALL " +
		       "SELECT f.user1 FROM Friend f WHERE f.user2.id = :userId AND f.status = :status AND f.isDeleted = 0")
		List<User> findFriendsByUserId(Long userId, String status);





	@Query("SELECT f FROM Friend f WHERE f.user1 = :user1 AND f.user2 = :user2")
	Friend findByUser1AndUser2(@Param("user1") User user1, @Param("user2") User user2);

	@Query("SELECT f FROM Friend f WHERE ((f.user1.id = :userId1 AND f.user2.id = :userId2) OR (f.user1.id = :userId2 AND f.user2.id = :userId1)) AND f.status = :status AND f.isDeleted = 0")
	Friend findByUsersAndStatus(@Param("userId1") Long userId1, @Param("userId2") Long userId2, @Param("status") String status);

	
	@Query("SELECT f FROM Friend f WHERE ((f.user1.id=2 AND f.user2.id =3) OR (f.user1.id=3 AND f.user2.id =2)) AND f.status= :status AND f.isDeleted = 0")
	Friend findByUsersAndStatus2(String status);
	

}
