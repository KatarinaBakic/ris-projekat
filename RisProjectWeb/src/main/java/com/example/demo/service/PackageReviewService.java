package com.example.demo.service;

import java.util.Collection;
import java.util.List;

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
    	if(tourpackage != null) {
    		return rr.findByTourPackageAndActive(tourpackage);
    	}
    	
    	return null;
        
    }

    public Packagereview addReview(Packagereview review) {
        return rr.save(review);
    }

	public List<Packagereview> findByCategory(Long idCategory) {
		List<Packagereview> listPackageReview = null;
		
		if(idCategory == null || idCategory == -1) {
			listPackageReview = rr.findAllOrderByCategory();
		}else {
		
			Category category = cr.findById(idCategory);
			System.out.println(category);
			if(category != null) {
				listPackageReview = rr.findByCategory(category);
				System.out.println(listPackageReview.size());
			}
		}
		
		return listPackageReview;
	}
}
