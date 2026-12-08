package com.example.demo.service;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.demo.repositories.FavoriteRepository;
import com.example.demo.repositories.TourPackageRepository;

import model.Favorite;
import model.Tourpackage;
import model.Tourpackageimage;

@Service
public class TourPackageService {

	@Autowired
	TourPackageRepository tpr;

	@Autowired
	FavoriteRepository fr;

	public List<Tourpackage> getAllTourPackages(Integer delete) {
		return tpr.findByCategoryAndIsDeleted(delete);
	}

	public Tourpackage getTourPackageById(Integer id) {
		System.out.println(id);
		return tpr.findById(id).orElse(null);
	}

	public List<Tourpackage> getPackagesByCategory(Long categoryId, Integer delete) {
		return tpr.findByCategoryIdAndIsDeleted(categoryId, delete);
	}

	public Tourpackage deleteDestination(Long destinationId) {
		Tourpackage tp = tpr.findById(destinationId);

		if (tp != null) {

			tp.setIsDeleted(tp.getIsDeleted() * (-1));
			tpr.save(tp);

			// Deaktiviramo sve favorite vezane za ovu destinaciju
			List<Favorite> favorites = fr.findByTourpackage(tp);
			for (Favorite fav : favorites) {
				fav.setIsDeleted(tp.getIsDeleted());
				fr.save(fav);
			}

			return tp;
		} else {
			return null;
		}
	}

}
