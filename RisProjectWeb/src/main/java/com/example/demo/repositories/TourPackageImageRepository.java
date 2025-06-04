package com.example.demo.repositories;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import model.Tourpackageimage;

public interface TourPackageImageRepository extends JpaRepository<Tourpackageimage, Long>{

	@Query("Select tpi From Tourpackageimage tpi where tpi.tourpackage.id =:id")
	List<Tourpackageimage> findByTourPackageId(Long id);

}
