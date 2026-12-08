package com.example.demo.service;

import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.demo.dtos.CategoryDTO;
import com.example.demo.dtos.TourPackageDTO;
import com.example.demo.dtos.TourPackageImageDTO;
import com.example.demo.repositories.CategoryRepository;
import com.example.demo.repositories.TourPackageImageRepository;
import com.example.demo.repositories.TourPackageRepository;

import jakarta.transaction.Transactional;
import model.Category;
import model.Tourpackage;

@Service
public class CategoryService {

	@Autowired
	CategoryRepository cr;
	
	@Autowired
	TourPackageRepository tpr;
	
	@Autowired
	TourPackageImageRepository tpir;
	
	public List<Category> findAllCategories() {
		return cr.findAll();
	}

	public boolean findByName(String name) {
		return cr.findByName(name).isPresent();
	}

	public Category findById(Long categoryId) {
		// TODO Auto-generated method stub
		return cr.findById(categoryId);
	}
	
	@Transactional
	public List<CategoryDTO> getCategoriesWithPackages() {
	    List<Category> categories = cr.findAllWithPackages();
	    List<CategoryDTO> categoryDTOs = new ArrayList<>();

	    for (Category category : categories) {
	        CategoryDTO dto = new CategoryDTO();
	        dto.setId(category.getId());
	        dto.setName(category.getName());
	        // ... ostala polja za kategoriju ...

	        List<TourPackageDTO> packages = category.getTourpackages().stream()
	            .filter(pkg -> pkg.getIsDeleted() == -1)
	            .map(pkg -> {
	                TourPackageDTO pDto = new TourPackageDTO();
	                // 1. OBAVEZNO POSTAVI ID DA NE BUDE 0
	                pDto.setId(pkg.getId()); 
	                pDto.setTitle(pkg.getTitle());
	                pDto.setPrice(pkg.getPrice());
	                pDto.setDescription(pkg.getDescription());

	                // 2. MAPIRAJ SLIKE DA NE BI BILE NULL
	                if (pkg.getTourpackageimages() != null) {
	                    List<TourPackageImageDTO> imgDtos = pkg.getTourpackageimages().stream()
	                        .map(img -> new TourPackageImageDTO(img.getImageUrl(), img.getIsMain()))
	                        .collect(Collectors.toList());
	                    pDto.setTourpackageimages(imgDtos);
	                    System.out.println("Broj slika u entitetu: " + pkg.getTourpackageimages().size());
	                }
	                
	                return pDto;
	            })
	            .collect(Collectors.toList());
	        
	        dto.setTourPackages(packages);
	        categoryDTOs.add(dto);
	    }
	     System.out.println("Broj slika u entitetu: " + categoryDTOs);
         
	    return categoryDTOs;
	}
	
	@Transactional
	public boolean deleteCategoryAndDestinations(Long categoryId) {
		Category category = cr.findById(categoryId);
	    if (category == null) {
	        return false;
	    }
	    
	    List<Tourpackage> packages = tpr.findByCategoryId(categoryId);
	    if (packages != null && !packages.isEmpty()) {
	    	for (Tourpackage tourpackage : packages) {
	    		 tpir.deleteByTourpackage(tourpackage);
	    		 tpr.delete(tourpackage);
			}
	    }

	    cr.delete(category);
	    return true;
	}
}
