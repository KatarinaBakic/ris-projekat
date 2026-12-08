package com.example.demo.repositories;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import model.Category;
import model.Tourpackage;
import model.User;

public interface TourPackageRepository extends JpaRepository<Tourpackage, Integer> {

	List<Tourpackage> findByCategoryIdAndIsDeleted(Long categoryId, Integer del);

	Tourpackage findById(Long destinationId);
	
	@Query("SELECT t from Tourpackage t where t.isDeleted = -1 and t.category =:cat")
	List<Tourpackage> findTourpackagesByCategory(Category cat);
	
	@Query("SELECT t from Tourpackage t where t.isDeleted =:del order by t.category.name")
	List<Tourpackage> findByCategoryAndIsDeleted(Integer del);

	List<Tourpackage> findByCategoryId(Long categoryId);

	@Query("SELECT t from Tourpackage t where t.isDeleted = -1")
	List<Tourpackage> findAllOrderByCategory();
}
