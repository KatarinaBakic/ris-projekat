package com.example.demo.service;

import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.demo.dtos.CategoryDTO;
import com.example.demo.dtos.TourPackageDTO;
import com.example.demo.repositories.CategoryRepository;

import jakarta.transaction.Transactional;
import model.Category;

@Service
public class CategoryService {

	@Autowired
	CategoryRepository cr;
	
	public List<Category> findAllCategories() {
		return cr.findAll();
	}

	public boolean findByName(String name) {
		return cr.findByName(name).isPresent();
	}

	@Transactional
	public List<CategoryDTO> getCategoriesWithPackages() {
		List<Category> categories = cr.findAllWithPackages();
        List<CategoryDTO> categoryDTOs = new ArrayList<>();

        for (Category category : categories) {
            CategoryDTO dto = new CategoryDTO();
            dto.setName(category.getName());
            dto.setDescription(category.getDescription());
            dto.setImageUrl(category.getImageUrl());

            List<TourPackageDTO> packages = category.getTourpackages().stream()
                .map(pkg -> new TourPackageDTO(pkg.getTitle(), pkg.getPrice(), pkg.getDescription()))
                .collect(Collectors.toList());
            dto.setTourPackages(packages);

            categoryDTOs.add(dto);
        }

        return categoryDTOs;
	}
}
