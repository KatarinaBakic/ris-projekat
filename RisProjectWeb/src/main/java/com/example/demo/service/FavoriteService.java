package com.example.demo.service;

import java.sql.Timestamp;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.ZoneOffset;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.demo.repositories.FavoriteRepository;
import com.example.demo.repositories.TourPackageRepository;

import model.Favorite;
import model.Tourpackage;
import model.User;

@Service
public class FavoriteService {

	@Autowired
	FavoriteRepository fr;
	
	@Autowired
	TourPackageRepository tpr;
	
	public List<Long> findByUser(User user) {
		return fr.findByUser(user);
	}

	public Favorite addDestinationToFavorites(User user, Long destinationId) {
		Favorite favorite = new Favorite();
		
		LocalDateTime now = LocalDateTime.now();
		Timestamp timestamp = Timestamp.from(now.toInstant(ZoneOffset.UTC));
		Favorite existFavorite = fr.findByUserAndTourpackage(user, tpr.findById(destinationId));
		
		//provera da li vec postoji zapis, ako postoji -> update delete status i vremena:
		if(existFavorite != null) {
			existFavorite.setAddedAt(timestamp);
			existFavorite.setIsDeleted(existFavorite.getIsDeleted()*(-1));

			return fr.save(existFavorite);
		} else {
			favorite.setAddedAt(timestamp);
			favorite.setIsDeleted(-1);
			favorite.setUser(user);
			favorite.setTourpackage(tpr.findById(destinationId));
		
			return fr.save(favorite);
			
		}
	}

	public List<Tourpackage> findFavoritesTourpackagesByUser(User user) {
		
		List<Tourpackage> list = fr.findFavoritesByUser(user);
		/*
		for (Tourpackage tourpackage : list) {
			System.out.println(tourpackage.getTitle() + " " + tourpackage.getPrice() + " " + tourpackage.getCategory().getName());
		} */
		
		return fr.findFavoritesByUser(user);
	}

	public List<Tourpackage> findFavoritesTourpackagesByUserAndCategoryId(User user, Long categoryId) {

		return fr.findByUserAndCategory(user, categoryId);
	}

	public Favorite removeDestinationFromFavorites(User user, Long destinationId) {
		Favorite existFavorite = fr.findByUserAndTourpackage(user, tpr.findById(destinationId));
		
		if(existFavorite != null) {
		
			LocalDateTime now = LocalDateTime.now();
			Timestamp timestamp = Timestamp.from(now.toInstant(ZoneOffset.UTC));
			
			existFavorite.setIsDeleted(1);
			existFavorite.setAddedAt(timestamp);
			
			return fr.save(existFavorite);
		}
		
		return null;
	}

}
