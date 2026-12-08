package com.example.demo.repositories;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import model.Category;
import model.Packagereview;
import model.Tourpackage;
import model.User;

public interface PackageReviewRepository extends JpaRepository<Packagereview, Long> {
    
	@Query("Select pr from Packagereview pr where pr.isDeleted = 0 and pr.tourpackage=:tourPackage order by pr.tourpackage.category.name")
    List<Packagereview> findByTourPackageAndActive(Tourpackage tourPackage);

	@Query("Select pr from Packagereview pr where pr.isDeleted = 0 order by pr.tourpackage.category.name")
	List<Packagereview> findAllOrderByCategory();

	@Query("Select pr from Packagereview pr where pr.isDeleted = 0 and pr.tourpackage.category =:category order by pr.tourpackage.category.name")
	List<Packagereview> findByCategory(Category category);

	@Query("SELECT r.tourpackage.id AS packageId, AVG(r.rating) AS avgRating " +
	           "FROM Packagereview r " +
	           "GROUP BY r.tourpackage.id")
	    List<Object[]> findAverageRatingForAllPackages();
}
