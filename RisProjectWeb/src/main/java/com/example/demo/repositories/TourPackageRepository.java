package com.example.demo.repositories;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import model.Category;
import model.Tourpackage;
import model.User;

public interface TourPackageRepository extends JpaRepository<Tourpackage, Integer> {

	List<Tourpackage> findByCategoryId(Long categoryId);

	Tourpackage findById(Long destinationId);
	
	@Query("SELECT t from Tourpackage t where t.isDeleted = 0 and t.category =:cat")
	List<Tourpackage> findTourpackagesByCategory(Category cat);
	
	@Query("SELECT t from Tourpackage t where t.isDeleted = 0 order by t.category.name")
	List<Tourpackage> findAllOrderByCategory();
	
	//@Query("SELECT tp, tpi FROM TourPackage tp LEFT JOIN TourPackageImage tpi ON tp.id = tpi.tourPackageId WHERE tp.isDeleted = false AND (tpi.isDeleted = false OR tpi IS NULL)")
	//List<Object[]> findAllTourPackagesWithImages();
}
