package com.example.demo.repositories;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import model.Favorite;
import model.Tourpackage;
import model.User;

public interface FavoriteRepository extends JpaRepository<Favorite, Long> {

	@Query("SELECT f.tourpackage.id FROM Favorite f WHERE  f.isDeleted = -1  and f.user = :user  and f.tourpackage.isDeleted= -1 order by f.tourpackage.category ")
	List<Long> findByUser(User user);

	Favorite findByUserAndTourpackage(User user, Tourpackage byId);
																						   
	@Query("SELECT f.tourpackage FROM Favorite f WHERE f.isDeleted =-1 and f.user = :user and f.tourpackage.isDeleted =  -1 order by f.tourpackage.category.name")
	List<Tourpackage> findFavoritesByUser(User user);

	@Query("SELECT f.tourpackage FROM Favorite f WHERE  f.isDeleted = -1  and f.user = :user and f.tourpackage.category.id =:categoryId and f.tourpackage.isDeleted = -1")
	List<Tourpackage> findByUserAndCategory(User user, Long categoryId);

	List<Favorite> findByTourpackage(Tourpackage tp);
}
