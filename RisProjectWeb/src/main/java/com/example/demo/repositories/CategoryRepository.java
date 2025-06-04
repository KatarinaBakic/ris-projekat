package com.example.demo.repositories;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import model.Category;

public interface CategoryRepository extends JpaRepository<Category, Integer>{

	Category findById(Long categoryId);

	Optional<Category> findByName(String name);

	@Query("SELECT c FROM Category c LEFT JOIN FETCH c.tourpackages")
	List<Category> findAllWithPackages();
}
