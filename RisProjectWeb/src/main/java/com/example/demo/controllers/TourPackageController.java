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
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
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
import com.example.demo.service.PackageReviewService;
import com.example.demo.service.TourPackageImageService;
import com.example.demo.service.TourPackageService;
import com.example.demo.service.UserService;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.validation.constraints.Min;
import model.Category;
import model.Favorite;
import model.Tourpackage;
import model.Tourpackageimage;
import model.User;

@Controller
@RequestMapping("/tours/")
public class TourPackageController {

	private static String BASE_IMAGE_URL = "/risTourist/uploadImages/";
	
	@Autowired
	TourPackageService tps;

	@Autowired
	PackageReviewService prs;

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
	TourPackageImageService tpis;
	
	@Autowired
	PackageReviewController prc;

	@Autowired
	TourPackageImageRepository tpir;

	@Value("${upload.dir}")
	private String uploadDir;

	@GetMapping("/tourPackages")
	public String getTourPackages(Model model) {
		model.addAttribute("tourPackages", tps.getAllTourPackages(-1));
		return "tourPackages"; 
	}

	@GetMapping("/newTourPackage")
	public String getNewTourPackagePage(HttpServletRequest request, Model model) {

		Long userId = (Long) request.getSession().getAttribute("userId");
		List<Category> categories = cr.findAll();

		model.addAttribute("categories", categories);
		model.addAttribute("userId", userId);

		return "newTourPackage";
	}

	@GetMapping("/tourPackageDetails")
	@ResponseBody
	public TourPackageDTO getTourPackageDetails(@RequestParam("packageTourId") Integer packageTourId) {

		System.out.println("TI SAm");
		Tourpackage tourPackage = tps.getTourPackageById(packageTourId);
		
		TourPackageDTO dtoResponse = new TourPackageDTO();
		dtoResponse.setId(packageTourId);
		dtoResponse.setTitle(tourPackage.getTitle());
		dtoResponse.setDescription(tourPackage.getDescription());
		dtoResponse.setPrice(tourPackage.getPrice());
		dtoResponse.setCategoryId(tourPackage.getCategory().getId());
		dtoResponse.setCategoryName(tourPackage.getCategory().getName());
		dtoResponse.setLatitude(tourPackage.getLatitude());
		dtoResponse.setLongitude(tourPackage.getLongitude());
		
		List<com.example.demo.dtos.TourPackageImageDTO> slikeDtoList = new ArrayList<>();
	    
	    // Proveri da li tvoj entitet 'Tourpackage' ima metodu getTourpackageimages()
	    if (tourPackage.getTourpackageimages() != null) {
	        for (model.Tourpackageimage tpi : tourPackage.getTourpackageimages()) {
	            com.example.demo.dtos.TourPackageImageDTO sDto = new com.example.demo.dtos.TourPackageImageDTO();
	            sDto.setImageUrl(tpi.getImageUrl());
	            sDto.setIsMain(tpi.getIsMain());
	            slikeDtoList.add(sDto);
	        }
	    }
		
		dtoResponse.setTourpackageimages(slikeDtoList);
		
		// Izvlačimo mapu svih prosečnih ocena preko servisa za Packagereview
	    Map<Long, Double> avgRatings = prs.getAverageRatings();
	    
	    // Uzimamo ocenu za konkretan paket (pazimo na Long/Integer konverziju)
	    Double rating = avgRatings.get(Long.valueOf(packageTourId));
	    
	    // Ako nema ocena, šaljemo 0.0 da Android ne bi "pukao" na null
	    dtoResponse.setAverageRating(rating != null ? rating : 0.0);
		
	    System.out.println(dtoResponse);
		return dtoResponse; 
	}

	@GetMapping("/favourites")
	public String getFavouritesTours(@RequestParam(value = "idCategory", required = false) Long categoryId,
			HttpServletRequest request, Model model) {
		
		Long userId = (Long) request.getSession().getAttribute("userId");
		User user = ur.findById(userId).get();

		List<Tourpackage> favoriteTourpackages = null;
		System.out.println("Kategorija: " + categoryId);
		if (categoryId != null && categoryId > 0) {
			favoriteTourpackages = fs.findFavoritesTourpackagesByUserAndCategoryId(user, categoryId);
		} else {
			favoriteTourpackages = fs.findFavoritesTourpackagesByUser(user);
		}
		
		for (Tourpackage tourpackage : favoriteTourpackages) {
			System.out.println(tourpackage.getTitle() + " : delete " + tourpackage.getIsDeleted() );
		}
		
		Map<Long, Double> avgRatings = prs.getAverageRatings();		
		model.addAttribute("avgRatings", avgRatings);
		
		model.addAttribute("categoryId", categoryId);
		model.addAttribute("categories", cs.findAllCategories());
		model.addAttribute("favoriteTourpackages", favoriteTourpackages);
		model.addAttribute("userFavoriteDestinations", fs.findByUser(user));
		model.addAttribute("imagesByTourPackage", tpis.getImagesByTourPackage());
		
		return "favouriteTours";
	}

	@PostMapping("/removeDestinationFromFavorites")
	public String removeFromFavorites(@RequestParam("destinationId") Long destinationId, HttpServletRequest request,
			Model model) {

		User user = null;
		Long userId = (Long) request.getSession().getAttribute("userId");
		if (userId != null) {
			user = us.getUserById(userId);
		}

		if (user != null) {
			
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

			return "favouriteTours"; 

		} else {
			return "redirect:/login"; 
		}
	}

	@PostMapping("/createNew")
	public String addTourPackage(@ModelAttribute Tourpackage tourPackage, @RequestParam("categoryId") Long categoryId,
			@RequestParam("image") MultipartFile image, HttpServletRequest request, Model m,
			RedirectAttributes redirectAttributes) throws IOException {
		Long userId = (Long) request.getSession().getAttribute("userId");
		User user = ur.findById(userId).get();
		Category category = cr.findById(categoryId);

		if (user != null) {
			tourPackage.setUser(user);
			tourPackage.setCategory(category);
			tourPackage.setCreatedAt(new Timestamp(System.currentTimeMillis()));
			tourPackage.setIsDeleted(-1);
			tourPackage.setIsMain(1);

			Path uploadPath = Paths.get(uploadDir);
			if (!Files.exists(uploadPath)) {
				System.out.println("TU SAM");
				Files.createDirectories(uploadPath);
			}
			
			String fileName = image.getOriginalFilename(); // Generisanje unikatnog naziva za fajl			
			Path filePath = uploadPath.resolve(fileName); // Putanja do fajla
			File fileToSave = filePath.toFile(); // Kreiranje fajla na određenoj putanji

			try (FileOutputStream fos = new FileOutputStream(fileToSave)) {
				fos.write(image.getBytes());
			}

			String imageUrl = BASE_IMAGE_URL + fileName; // URL koji će biti sačuvan u bazi
		
			Tourpackage newTP = tpr.save(tourPackage);
			if (newTP == null) {

				redirectAttributes.addFlashAttribute("errorMessageTP",
						"Dupliran je kljuc u tabeli, molimo Vas izaberite drugi kljuc za unos imena! ");
				return "redirect:/tours/newTourPackage";
			}

			Tourpackageimage newTPI = new Tourpackageimage();
			newTPI.setImageUrl(imageUrl);
			newTPI.setIsDeleted(-1);
			newTPI.setIsMain(1);
			newTPI.setTourpackage(tourPackage);

			if (tpir.save(newTPI) != null) {
				redirectAttributes.addFlashAttribute("successMessageTP",
						"Aranžman <strong>" + tourPackage.getTitle() + ", čija je kategorija "
								+ tourPackage.getCategory().getName() + " </strong> je uspešno sačuvan.");
			} else {
				redirectAttributes.addFlashAttribute("successMessageTP",
						"Aranžman <strong>" + tourPackage.getTitle() + ", čija je kategorija "
								+ tourPackage.getCategory().getName()
								+ " </strong> je uspešno sačuvan, ali slika aranzmana nije uspesno sacuvana.");
			}
		} else {
			redirectAttributes.addFlashAttribute("errorMessageTP", "Dogodila se greška prilikom čuvanja aranžmana.");
		}

		m.addAttribute("categories", cr.findAll());
		m.addAttribute("imagesByTourPackage", tpis.getImagesByTourPackage());
		
		return "redirect:/tours/newTourPackage"; 
	}


	@PostMapping("/favourites")
	public String addReviewFavorite(@RequestParam("ptId") Long tourPackageId,
			@RequestParam(value = "rating", defaultValue = "0") int rating, @RequestParam("review") String reviewText,
			HttpServletRequest request, Model model) {
		Long userId = (Long) request.getSession().getAttribute("userId");
		User user = ur.findById(userId).get();

		if (userId == null) {
			return "redirect:/login";
		}

		Map<Long, Double> avgRatings = prs.getAverageRatings();
		model.addAttribute("avgRatings", avgRatings);
		
		System.out.println("rating: "+ rating + " : "+ reviewText);
		
		prc.addReview(tourPackageId, rating, reviewText, user, request, model);
		return "/tours/favouriteTours";
	}

	@PostMapping("/deleteDestination")
	public String deleteDestination(@RequestParam("destinationId") Long destinationId, HttpServletRequest request,
			Model model) {

		User user = (User) request.getSession().getAttribute("user");
		if (user != null) {
			// Pozivanje servisa za postavljanje statusa del = 1 (obrisano -> del =1)
			Tourpackage deleted = tps.deleteDestination(destinationId);
			String action = (String) request.getSession().getAttribute("action");
			
			int del = -1;
			if (action == null) {
				action = "active";
			} 

			if ("deleted".equals(action)) {
			    request.getSession().setAttribute("action", "deleted");
				del = 1;
			} else {
			    request.getSession().setAttribute("action", "active");
			}

			Long categoryId = (Long) request.getSession().getAttribute("categoryId");
			if (deleted != null) {
				
				List<Tourpackage> tourPackages;
				if (categoryId != null && categoryId > 0) {
					tourPackages = tps.getPackagesByCategory(categoryId, del);
				} else {
					tourPackages = tps.getAllTourPackages(del);
				}

				model.addAttribute("tourPackages", tourPackages);
				model.addAttribute("categoryId", categoryId);
				model.addAttribute("userFavoriteDestinations", fs.findByUser(user));
				model.addAttribute("action", action);
				model.addAttribute("imagesByTourPackage", tpis.getImagesByTourPackage());
			}
			return "redirect:/users/userPage?userId=" + user.getId() + "&categoryId=" + categoryId + "&action="
			+ action;
		} else {
			return "redirect:/login";
		}		
	}

	@PostMapping("/updateDestination")
	public String updateDestination(@RequestParam("id") Long id, @RequestParam("title") String title,
			@RequestParam("description") String description, @RequestParam("price") @Min(1) Float price,
			@RequestParam("categoryId") Long categoryId, 
			@RequestParam(value = "imageFile", required = false) MultipartFile image,
			HttpServletRequest request,
			RedirectAttributes redirectAttributes, Model model) throws IOException {
		User user = (User) request.getSession().getAttribute("user");
		

		String action = (String) request.getSession().getAttribute("action");
	
		int del = -1;
		if (action != null && "deleted".equals(action)) {
			del = 1;
		} else {
			action = "active";
		}
		Long catId = (Long) request.getSession().getAttribute("categoryId");
		
		if (user != null) {
			
			Tourpackage tourPackage = tpr.findById(id);
			if (tourPackage != null) {

				tourPackage.setTitle(title);
				tourPackage.setDescription(description);
				tourPackage.setPrice(price);

				Category category = cr.findById(categoryId);
				if (category != null) {
					tourPackage.setCategory(category);
				}

				if (!image.isEmpty()) {
			    
					Path uploadPath = Paths.get(uploadDir);					
					if (!Files.exists(uploadPath)) {
						Files.createDirectories(uploadPath);
					}

					String fileName = image.getOriginalFilename();
					Path filePath = uploadPath.resolve(fileName);
					File fileToSave = filePath.toFile();

					try (FileOutputStream fos = new FileOutputStream(fileToSave)) {
						fos.write(image.getBytes());
					}

					// URL koji će biti sačuvan u bazi
					String imageUrl = BASE_IMAGE_URL + fileName;
			        
					Tourpackageimage tpImage = tpis.getTourPackageByIdAndImageUrl(tourPackage.getId(), imageUrl);
					//TODO: ako nemamo zapis za sliku onda dodajemo novi i postavljamo ga da je isDelete = -1 i isMain = 1
					// za sve ostale zapise gde imamo taj touPackageId u tabeli za sliku postavljamo da je isDelete =1 i isMain =0 
					//ako imamo zapis za bas taj imageUrl i tourPackageId, onda njegov isDelete postavljamo na -1 i isMain =1, 
					// a za ostale zapise tog tourPAckageId postavljamo na isDelete=1 i isMain=0 

					if(tpImage == null) { 
					
						Tourpackageimage newTPI = new Tourpackageimage();
						newTPI.setImageUrl(imageUrl);
						newTPI.setIsDeleted(-1);
						newTPI.setIsMain(1);
						newTPI.setTourpackage(tourPackage);
						tpir.save(newTPI) ; 
					}else {
						
						System.out.println("Postojeci zapis: "+ tpImage);
						tpImage.setIsDeleted(-1);
				        tpImage.setIsMain(1);
				        tpir.save(tpImage); 
					}
					
					List<Tourpackageimage> allImages = tpir.findByTourPackageId(tourPackage.getId());
					for (Tourpackageimage img : allImages) {
				        if (!img.getImageUrl().equals(imageUrl)) {
				            img.setIsDeleted(1);
				            img.setIsMain(0);
				            tpir.save(img); 
				            System.out.println("ID: " + img.getId());
				        }
				    }
				}
				tpr.save(tourPackage);
				redirectAttributes.addFlashAttribute("successMessageResponse",
						"Destinacija " + title + " je uspešno ažurirana.");
			} else {
				redirectAttributes.addFlashAttribute("errorMessageResponse",
						"Destinacija " + title + "nije pronađena.");
			}
			
			redirectAttributes.addFlashAttribute("action", action);
		return "redirect:/users/userPage?userId=" + user.getId() + "&categoryId=" + catId + "&action="
					+ action;
		}
		return "redirect:/login"; 
	}
	
	@GetMapping("/availableDestinations")
	public String getAvailableDestinations(Model model) {
		List<CategoryDTO> categories = cs.getCategoriesWithPackages();
	    model.addAttribute("categories", categories);
	   
		return "availableDestinations";
	}
	
	//ANDROID APP:
	
	@GetMapping("/api/favourites")
	@ResponseBody 
	public List<Tourpackage> getFavouritesApi(
	        @RequestParam("userId") Long userId, 
	        @RequestParam(value = "idCategory", required = false) Long categoryId) {
	    
	    User user = ur.findById(userId).orElse(null);
	    if (user == null) 
	    	return new ArrayList<>();

	    List<Tourpackage> favoriteTourpackages;
	    
	    if (categoryId != null && categoryId > 0) {
	        favoriteTourpackages = fs.findFavoritesTourpackagesByUserAndCategoryId(user, categoryId);
	    } else {
	        favoriteTourpackages = fs.findFavoritesTourpackagesByUser(user);
	    }
	    
	    return favoriteTourpackages;
	}
	
	@GetMapping("/api/availableDestinations")
	@ResponseBody
	public List<CategoryDTO> getAvailableDestinationsApi() {
		System.out.println("TU  SAM");
	    return cs.getCategoriesWithPackages(); 
	}
	
	@PostMapping("/api/deletedDestination")
	@ResponseBody
	public Map<String, Object> deleteDestinationApi(@RequestParam("destinationId") Long destinationId) {
	    Map<String, Object> response = new HashMap<>();
	    
	    System.out.println("TU SAM");
	    try {
	      
	        Tourpackage deleted = tps.deleteDestination(destinationId);
	      
	        System.out.println(deleted);
	        
	        if (deleted != null) {
	            response.put("success", true);
	            response.put("message", "Destinacija je uspešno obrisana.");
	        } else {
	            response.put("success", false);
	            response.put("message", "Destinacija nije pronađena.");
	        }
	    } catch (Exception e) {
	        response.put("success", false);
	        response.put("message", "Greška na serveru: " + e.getMessage());
	    }
	    return response;
	}
	
	@PostMapping("/api/updateDestination")
	@ResponseBody
	public Map<String, Object> updateDestinationApi(
	        @RequestParam("id") Long id,
	        @RequestParam("title") String title,
	        @RequestParam("description") String description,
	        @RequestParam("price") Float price,
	        @RequestParam("categoryId") Long categoryId,
	        @RequestParam("latitude") Double latitude, 
	        @RequestParam("longitude") Double longitude,
	        @RequestParam(value = "imageFile", required = false) MultipartFile image) {

		System.out.println("KATEGORIJA : " + categoryId);
	    Map<String, Object> response = new HashMap<>();
	    try {
	        Tourpackage tourPackage = tpr.findById(id);
	        if (tourPackage == null) {
	            response.put("success", false);
	            response.put("message", "Destinacija nije pronađena.");
	            return response;
	        }

	        tourPackage.setTitle(title);
	        tourPackage.setDescription(description);
	        tourPackage.setPrice(price);
	        Category category = cr.findById(categoryId);
	        if (category != null) tourPackage.setCategory(category);

	        // Obrada slike (ako je poslata nova)
	        if (image != null && !image.isEmpty()) {
	            Path uploadPath = Paths.get(uploadDir);
	            if (!Files.exists(uploadPath)) Files.createDirectories(uploadPath);

	            String fileName = UUID.randomUUID().toString() + "_" + image.getOriginalFilename();
	            Path filePath = uploadPath.resolve(fileName);
	            
	            try (FileOutputStream fos = new FileOutputStream(filePath.toFile())) {
	                fos.write(image.getBytes());
	            }

	            String imageUrl = BASE_IMAGE_URL + fileName;

	            Tourpackageimage newTPI = new Tourpackageimage();
	            newTPI.setImageUrl(imageUrl);
	            newTPI.setIsDeleted(-1);
	            newTPI.setIsMain(1);
	            newTPI.setTourpackage(tourPackage);
	            tpir.save(newTPI);

	            // Postavljanje starih slika na isDeleted = 1
	            List<Tourpackageimage> allImages = tpir.findByTourPackageId(tourPackage.getId());
	            for (Tourpackageimage img : allImages) {
	                if (!img.getImageUrl().equals(imageUrl)) {
	                    img.setIsDeleted(1);
	                    img.setIsMain(0);
	                    tpir.save(img);
	                }
	            }
	        }
	        if(latitude!=null && longitude != null) {
	        	tourPackage.setLatitude(latitude);
	        	tourPackage.setLongitude(longitude);
	        }

	        tpr.save(tourPackage);
	        response.put("success", true);
	        response.put("message", "Uspešno ažurirano.");
	        
	    } catch (Exception e) {
	        response.put("success", false);
	        response.put("message", "Greška: " + e.getMessage());
	    }
	    return response;
	}
	
	@PostMapping("/api/restoreDestination")
	@ResponseBody
	public Map<String, Object> restoreDestinationApi(@RequestParam("destinationId") Long id) {
	    Map<String, Object> response = new HashMap<>();
	    try {
	        // Pronađi aranžman u bazi preko repozitorijuma
	        Tourpackage tp = tpr.findById(id);
	        if (tp != null) {
	            tp.setIsDeleted(-1); // Vraćamo ga u aktivno stanje
	            tpr.save(tp); // Čuvamo izmenu
	            response.put("success", true);
	            response.put("message", "Aranžman je ponovo aktivan!");
	        } else {
	            response.put("success", false);
	            response.put("message", "Aranžman nije pronađen.");
	        }
	    } catch (Exception e) {
	        response.put("success", false);
	        response.put("message", "Greška: " + e.getMessage());
	    }
	    return response;
	}
	
	@PostMapping("/api/createNew") // Ova putanja mora da se slaže sa Androidom
	@ResponseBody
	public ResponseEntity<?> addTourPackageApi(
	        @RequestParam("title") String title,
	        @RequestParam("description") String description,
	        @RequestParam("price") Float price,
	        @RequestParam("categoryId") Long categoryId,
	        @RequestParam("userId") Long userId,
	        @RequestParam(value = "latitude", required = false) Double latitude, 
	        @RequestParam(value = "longitude", required = false) Double longitude,
	        @RequestParam("image") MultipartFile image) {

	    try {
	    	Tourpackage tourPackage = new Tourpackage();
	    	
	    	User user = ur.findById(userId).orElse(null);
	    	if (user == null) {
	    	    return ResponseEntity.status(HttpStatus.BAD_REQUEST).body("Korisnik nije pronađen!");
	    	}
	    	
	        Category category = cr.findById(categoryId);
	        System.out.println(user.getEmail());
	        System.out.println(category.getName());
	        
	        if (user != null) {
		        
		        tourPackage.setTitle(title);
		        tourPackage.setDescription(description);
		        tourPackage.setPrice(price);
		        tourPackage.setUser(user);
		        tourPackage.setCategory(category);
		       
		        tourPackage.setLatitude(latitude);
	            tourPackage.setLongitude(longitude);
		        
		        tourPackage.setCreatedAt(new Timestamp(System.currentTimeMillis()));
		        tourPackage.setIsDeleted(-1);
		        tourPackage.setIsMain(1);
	        }
	        
	        String fileName = image.getOriginalFilename();
	        Path uploadPath = Paths.get(uploadDir);
	        if (!Files.exists(uploadPath)) {
	            Files.createDirectories(uploadPath);
	        }
	        Path filePath = uploadPath.resolve(fileName);
	        Files.write(filePath, image.getBytes());

	        String imageUrl = BASE_IMAGE_URL + fileName;
	        Tourpackage savedTP = tpr.save(tourPackage);

	        Tourpackageimage tpi = new Tourpackageimage();
	        tpi.setImageUrl(imageUrl);
	        tpi.setIsDeleted(-1);
	        tpi.setIsMain(1);
	        tpi.setTourpackage(savedTP);
	        tpir.save(tpi);

	        return ResponseEntity.ok(savedTP); 

	    } catch (Exception e) {
	        return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body("Greška: " + e.getMessage());
	    }
	}
}
