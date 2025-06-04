package com.example.demo.controllers;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.math.BigDecimal;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.security.InvalidParameterException;
import java.sql.Timestamp;
import java.text.DecimalFormat;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.example.demo.dtos.CategoryDTO;
import com.example.demo.dtos.TourPackageDTO;
import com.example.demo.repositories.CategoryRepository;
import com.example.demo.repositories.FavoriteRepository;
import com.example.demo.repositories.TourPackageImageRepository;
import com.example.demo.repositories.TourPackageRepository;
import com.example.demo.repositories.UserRepository;
import com.example.demo.service.CategoryService;
import com.example.demo.service.FavoriteService;
import com.example.demo.service.TourPackageService;
import com.example.demo.service.UserService;

import jakarta.servlet.http.HttpServletRequest;
import model.Category;
import model.Favorite;
import model.Tourpackage;
import model.Tourpackageimage;
import model.User;

@Controller
@RequestMapping("/tours/")
public class TourPackageController {

	@Autowired
	TourPackageService tps;

	@Autowired
	UserRepository ur;

	@Autowired
	TourPackageRepository tpr;
	
	@Autowired
	CategoryRepository cr;
	
	@Autowired
	FavoriteService fs;
	
	@Autowired
	CategoryService cs;
	
	@Autowired
	UserService us;
	
	@Autowired
	PackageReviewController prc;
	
	@Autowired
	TourPackageImageRepository tpir;
	
	@Value("${upload.dir}")
    private String uploadDir;
	
	@GetMapping("/tourPackages")
	public String getTourPackages(Model model) {
		model.addAttribute("tourPackages", tps.getAllTourPackages());
		return "tourPackages"; // Vraća JSP stranicu "tourPackages.jsp"
	}
	
	@GetMapping("/newTourPackage")
	public String getNewTourPackagePage(HttpServletRequest request, Model model) {
		
		Long userId = (Long) request.getSession().getAttribute("userId");
		List<Category> categories = cr.findAll();
		
		model.addAttribute("categories", categories);
		model.addAttribute("userId", userId);
		
		return "newTourPackage";
	}
/*
	@GetMapping("/tourPackages/details/{id}")
	public String getTourPackageDetails(@PathVariable("idPackage") Integer id, Model model) {
		Tourpackage tourPackage = tps.getTourPackageById(id);
		model.addAttribute("tourPackage", tourPackage);
		return "tourPackageDetails";
	}*/
	
	@GetMapping("/tourPackageDetails")
	@ResponseBody
	public TourPackageDTO getTourPackageDetails(@RequestParam("packageTourId") Integer packageTourId) {
		
	    // Dohvatite detalje o aranžmanu na osnovu ID-a
	    Tourpackage tourPackage = tps.getTourPackageById(packageTourId);
	    
	    TourPackageDTO dtoResponse = new TourPackageDTO();
	   
	    dtoResponse.setId(packageTourId);
	    dtoResponse.setTitle(tourPackage.getTitle());
	    dtoResponse.setDescription(tourPackage.getDescription());
	    dtoResponse.setPrice(tourPackage.getPrice());
	    
	    System.out.println(dtoResponse.toString());
	    return dtoResponse; // Spring će automatski pretvoriti ovo u JSON
	}

	@GetMapping("/favourites")
	public String getFavouritesTours(@RequestParam(value = "idCategory", required = false) Long categoryId, HttpServletRequest request, Model model) {
		System.out.println(categoryId);
		Long userId = (Long) request.getSession().getAttribute("userId");
		User user   = ur.findById(userId).get();
		
		System.out.println("UsER ID : " + userId);
		List<Tourpackage> favoriteTourpackages = null; 
		
	    if (categoryId != null && categoryId > 0) {
	    	favoriteTourpackages = fs.findFavoritesTourpackagesByUserAndCategoryId(user, categoryId);
	    } else {
	    	favoriteTourpackages = fs.findFavoritesTourpackagesByUser(user);
	    }
	    model.addAttribute("categoryId", categoryId);
		model.addAttribute("categories", cs.findAllCategories());
		model.addAttribute("favoriteTourpackages", favoriteTourpackages);
		model.addAttribute("userFavoriteDestinations", fs.findByUser(user));
		
		return "favouriteTours";
	}
	
	@PostMapping("/removeDestinationFromFavorites")
	public String removeFromFavorites(@RequestParam("destinationId") Long destinationId, HttpServletRequest request, Model model) {
		
		User user = null;
	    Long userId = (Long) request.getSession().getAttribute("userId");
	   	if(userId != null) {
	   		 user = us.getUserById(userId);
	   	}
	   
	    if (user != null) {
	            // Pozivanje servisa za dodavanje destinacije u omiljene
	    	Favorite remove = fs.removeDestinationFromFavorites(user, destinationId);
	        if (remove != null) {
	        
	        	Long categoryId = (Long) request.getSession().getAttribute("categoryId");
	         	    
	        	List<Tourpackage> favoriteTourpackages = null; 
	    		
	    	    if (categoryId != null && categoryId > 0) {
	    	    	favoriteTourpackages = fs.findFavoritesTourpackagesByUserAndCategoryId(user, categoryId);
	    	    } else {
	    	    	favoriteTourpackages = fs.findFavoritesTourpackagesByUser(user);
	    	    }
	            	 
	        	model.addAttribute("categories", cs.findAllCategories());
	        	model.addAttribute("favoriteTourpackages", favoriteTourpackages);
	        	model.addAttribute("categoryId", categoryId);
	        	model.addAttribute("userFavoriteDestinations", fs.findByUser(user));	
	         } 	         
	    
	        return "favouriteTours";  // Preusmeravanje na stranicu sa omiljenim destinacijama

	    }else {
	    	return "redirect:/login"; // Ako korisnik nije prijavljen
	    }
	}
	
	@PostMapping("/createNew")
	public String addTourPackage(@ModelAttribute Tourpackage tourPackage, @RequestParam("categoryId") Long categoryId, @RequestParam("image") MultipartFile image, HttpServletRequest request, Model m, RedirectAttributes redirectAttributes) throws IOException {
	    Long userId = (Long) request.getSession().getAttribute("userId");
	    User user = ur.findById(userId).get();
	    Category category = cr.findById(categoryId);

	    if (user != null) {
	        tourPackage.setUser(user); 
	        tourPackage.setCategory(category);
	        tourPackage.setCreatedAt(new Timestamp(System.currentTimeMillis()));
	        tourPackage.setIsDeleted(0); 

	        //String uploadDir = environment.getProperty("upload.dir");

	        // Kreiranje putanje gde će se slika čuvati
	        Path uploadPath = Paths.get(uploadDir);
	        System.out.println(uploadPath);
	        // Proverite da li direktorijum postoji, ako ne postoji kreirajte ga
	        if (!Files.exists(uploadPath)) { 
	        	System.out.println("TU SAM");
	            Files.createDirectories(uploadPath);
	        }

	        // Generisanje unikatnog naziva za fajl
	        String fileName =  image.getOriginalFilename();

	        // Putanja do fajla
	        Path filePath = uploadPath.resolve(fileName);

	        // Kreiranje fajla na određenoj putanji
	        File fileToSave = filePath.toFile();

	        System.out.println(filePath);
	        try (FileOutputStream fos = new FileOutputStream(fileToSave)) {
	            fos.write(image.getBytes());
	        }

	        // URL koji će biti sačuvan u bazi
	        String imageUrl = "/risTourist/uploadImages/" + fileName;
	        System.out.println( " IMAGE METHODE: " + imageUrl);
	        
	        
	        Tourpackage newTP = tpr.save(tourPackage);
		    if (newTP == null) {
		    	
		    	redirectAttributes.addFlashAttribute("errorMessageTP", "Dupliran je kljuc u tabeli, molimo Vas izaberite drugi kljuc za unos imena! ");
		    	return "redirect:/tours/newTourPackage";

		    	//      throw new InvalidParameterException("Neuspešno čuvanje aranžmana.");
		    } 
		    
		    Tourpackageimage newTPI = new Tourpackageimage();
		    newTPI.setImageUrl(imageUrl);
		    newTPI.setIsDeleted(-1);
		    newTPI.setTourpackage(tourPackage);
		    
		    if(tpir.save(newTPI) != null) {
		    	 redirectAttributes.addFlashAttribute("successMessageTP", "Aranžman <strong>" + tourPackage.getTitle() + ", čija je kategorija " + tourPackage.getCategory().getName() + " </strong> je uspešno sačuvan.");    	
		    }else {
		    	redirectAttributes.addFlashAttribute("successMessageTP", "Aranžman <strong>" + tourPackage.getTitle() + ", čija je kategorija " + tourPackage.getCategory().getName() + " </strong> je uspešno sačuvan, ali slika aranzmana nije uspesno sacuvana."); 
		    }
	    } else {
	    	redirectAttributes.addFlashAttribute("errorMessageTP", "Dogodila se greška prilikom čuvanja aranžmana.");
	    }

	    // Ažuriramo model sa svim kategorijama
	    List<Category> categories = cr.findAll();
	    m.addAttribute("categories", categories);

	    return "redirect:/tours/newTourPackage"; // Putanja do JSP stranice
	}

	//Dodavanje nove recenzije
	@PostMapping("/favourites")
	public String addReviewFavorite(@RequestParam("ptId") Long tourPackageId, @RequestParam(value = "rating", defaultValue = "0") int rating, 
										@RequestParam("review") String reviewText, HttpServletRequest request, Model model) {
		Long userId = (Long) request.getSession().getAttribute("userId");
		User user = ur.findById(userId).get();

		if (userId == null) {
			return "redirect:/login";
		}
		
		prc.addReview(tourPackageId, rating, reviewText, user, request, model);
//		rating = 0;
		System.out.println("TU SAM");
		return "/tours/favouriteTours";

	}	

}
