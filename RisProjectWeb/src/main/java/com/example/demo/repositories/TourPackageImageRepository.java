package com.example.demo.repositories;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import model.Tourpackage;
import model.Tourpackageimage;

public interface TourPackageImageRepository extends JpaRepository<Tourpackageimage, Long>{

	@Query("Select tpi From Tourpackageimage tpi where tpi.tourpackage.id =:id")
	List<Tourpackageimage> findByTourPackageId(Long id);

	@Query("SELECT t FROM Tourpackageimage t WHERE t.tourpackage.id = :tourpackageId AND t.imageUrl = :imageUrl")
	Tourpackageimage findByTourpackageIdAndImageUrl(@Param("tourpackageId") Long tourpackageId, @Param("imageUrl") String imageUrl);
	
	@Query("""
		    SELECT i.tourpackage.id, i.imageUrl 
		    FROM Tourpackageimage i 
		    WHERE i.isDeleted = -1 AND i.isMain = 1
		""")
		List<Object[]> findActiveImages();

	void deleteByTourpackage(Tourpackage tourpackage);
}
