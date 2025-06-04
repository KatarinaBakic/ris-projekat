package com.example.demo;

import java.util.List;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.autoconfigure.domain.EntityScan;

@SpringBootApplication
@EntityScan("model")
public class RisProjectWebApplication {

	public static void main(String[] args) {
		
		SpringApplication.run(RisProjectWebApplication.class, args);
	}

}
