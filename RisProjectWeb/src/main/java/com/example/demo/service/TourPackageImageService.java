package com.example.demo.service;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.demo.repositories.TourPackageImageRepository;

import model.Tourpackage;
import model.Tourpackageimage;

@Service
public class TourPackageImageService extends Tourpackageimage {

	@Autowired
	TourPackageImageRepository tpir;
	
	public Tourpackageimage getTourPackageByIdAndImageUrl(long tourPackageId, String imageUrl) {
		return tpir.findByTourpackageIdAndImageUrl(tourPackageId , imageUrl);
	}

	public Map<Long, List<String>> getImagesByTourPackage() {
		List<Object[]> results = tpir.findActiveImages();
        Map<Long, List<String>> imagesMap = new HashMap<>();

        for (Object[] row : results) {
            Long tourPackageId = (Long) row[0];
            String imageUrl = (String) row[1];

            imagesMap.computeIfAbsent(tourPackageId, k -> new ArrayList<>()).add(imageUrl);
        }

      //ispis-provera
        /*
	    for (Map.Entry<Long, List<String>> entry : imagesMap.entrySet()) {
	        Long tourId = entry.getKey();
	        List<String> imageUrls = entry.getValue();

	        System.out.println("Destinacija ID: " + tourId);
	        for (String imageUrl : imageUrls) {
	            System.out.println("   Slika: " + imageUrl);
	        }
	    }
        */
        return imagesMap;
    }

}
