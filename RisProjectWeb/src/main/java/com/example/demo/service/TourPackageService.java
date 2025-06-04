package com.example.demo.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.demo.repositories.TourPackageRepository;

import model.Tourpackage;

@Service
public class TourPackageService {

	@Autowired
	TourPackageRepository tpr;

	public List<Tourpackage> getAllTourPackages() {
		return tpr.findAll();
	}
	
	public Tourpackage getTourPackageById(Integer id) {
		return tpr.findById(id).get();
	}

	public List<Tourpackage> getPackagesByCategory(Long categoryId) {
		return tpr.findByCategoryId(categoryId);
	}
}
