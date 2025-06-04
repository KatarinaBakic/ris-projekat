package com.example.demo.controllers;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.example.demo.repositories.TourPackageRepository;
import com.example.demo.repositories.UserRepository;
import com.example.demo.service.CategoryService;
import com.example.demo.service.FavoriteService;
import com.example.demo.service.PackageReviewService;
import com.example.demo.service.TourPackageService;

import jakarta.servlet.http.HttpServletRequest;
import model.Packagereview;
import model.Tourpackage;
import model.User;

@Controller
@RequestMapping("/reviews")
public class PackageReviewController {

	@Autowired
	PackageReviewService reviewService;

	@Autowired
	TourPackageRepository tpr;

	@Autowired
	UserRepository ur;

	@Autowired
	FavoriteService fs;

	@Autowired
	CategoryService cs;
	
	@Autowired
	TourPackageService tps;

	// Prikazivanje recenzija za određeni aranžman
	@GetMapping("/tourpackage/{tourPackageId}")
	public String getReviews(@PathVariable("tourPackageId") Long tourPackageId, Model model) {
		List<Packagereview> reviews = reviewService.getReviewsByTourPackageId(tourPackageId);

		model.addAttribute("reviews", reviews);
		model.addAttribute("tourPackageId", tourPackageId);

		return "reviews";
	}

	public void addReview(Long tourPackageId, int rating, String reviewText, User user, HttpServletRequest request, Model model) {
		String reviewMessages = "";
		String successMessageResponse= "";
		String errorMessageResponse = "";
		
		if (rating == 0) {
			model.addAttribute("errorMessageResponse", "Molimo Vas izaberite ocenu i dodatje recenziju!");

		} else {

			Packagereview newReview = new Packagereview();
			if (reviewText != "") {
				newReview.setReview(reviewText);
			}

			Tourpackage tourpackage = tpr.findById(tourPackageId);
			
			newReview.setTourpackage(tourpackage);
			newReview.setUser(user);
			newReview.setRating(rating);
			
			
			if (reviewService.addReview(newReview) != null) {
				successMessageResponse = "Uspesno je dodata recenzija za " + tourpackage.getTitle() + ". Hvala Vam!";
			} else {

				errorMessageResponse = "Neuspesno dodavanje  recenzije za " + tourpackage.getTitle() + ", molimo Vas pokusajte ponovo! ";
			}

		}

		List<Tourpackage> favoriteTourpackages = null;
		List<Tourpackage> tourPackages = null;
		
		Long categoryId = (Long) request.getSession().getAttribute("categoryId");
		if (categoryId != null && categoryId > 0) {
			favoriteTourpackages = fs.findFavoritesTourpackagesByUserAndCategoryId(user, categoryId);
			tourPackages = tps.getPackagesByCategory(categoryId);
		} else {
			favoriteTourpackages = fs.findFavoritesTourpackagesByUser(user);
			 tourPackages = tps.getAllTourPackages();
		}
		
		model.addAttribute("user", user);
		model.addAttribute("categoryId", categoryId);
		model.addAttribute("categories", cs.findAllCategories());
		model.addAttribute("favoriteTourpackages", favoriteTourpackages);
		model.addAttribute("tourPackages", tourPackages);
		model.addAttribute("userFavoriteDestinations", fs.findByUser(user));
		
		// Poruke prebacujemo kroz RedirectAttributes
	 //   redirectAttributes.addFlashAttribute("successMessageResponse", successMessageResponse);
	  //  redirectAttributes.addFlashAttribute("errorMessageResponse", errorMessageResponse);
		model.addAttribute("successMessageResponse", successMessageResponse);
		model.addAttribute("errorMessageResponse", errorMessageResponse);

	}

}
