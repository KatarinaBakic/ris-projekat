package com.example.demo.service;

import java.util.Collection;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.demo.repositories.CategoryRepository;
import com.example.demo.repositories.PackageReviewRepository;
import com.example.demo.repositories.TourPackageRepository;
import com.example.demo.repositories.UserRepository;

import model.Category;
import model.Packagereview;
import model.Tourpackage;
import model.User;

@Service
public class PackageReviewService {

	@Autowired
	PackageReviewRepository rr;

	@Autowired
	TourPackageRepository tpr;

	@Autowired
	CategoryRepository cr;

	@Autowired
	UserRepository ur;

	public List<Packagereview> getReviewsByTourPackageId(Long tourPackageId) {

		Tourpackage tourpackage = tpr.findById(tourPackageId);
		if (tourpackage != null) {
			return rr.findByTourPackageAndActive(tourpackage);
		}

		return null;
	}

	public Packagereview addReview(Packagereview review) {
		return rr.save(review);
	}

	public List<Packagereview> findByCategory(Long idCategory) {
		List<Packagereview> listPackageReview = null;

		if (idCategory == null || idCategory == -1) {
			listPackageReview = rr.findAllOrderByCategory();
		} else {

			Category category = cr.findById(idCategory);
			System.out.println(category);
			if (category != null) {
				listPackageReview = rr.findByCategory(category);
				System.out.println(listPackageReview.size());
			}
		}

	    if (listPackageReview != null) {
	        for (Packagereview review : listPackageReview) {
	            if (review.getReview() == null || review.getReview().trim().isEmpty()) {
	                review.setReview("/");
	            }
	        }
	    }
		
		return listPackageReview;
	}

	public Map<Long, Double> getAverageRatings() {

		List<Object[]> results = rr.findAverageRatingForAllPackages();
		Map<Long, Double> avgRatings = new HashMap<>();
		for (Object[] row : results) {
			Long packageId = (Long) row[0];
			Double avgRating = (Double) row[1];
			avgRatings.put(packageId, avgRating);
			System.out.println(packageId + ":" + avgRating);
		}

		return avgRatings;
	}
}
