package com.riz.resultsapp.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.riz.resultsapp.dto.Results;
import com.riz.resultsapp.service.ResultService;
@CrossOrigin(origins = "*")

@RestController
public class ResultController {
	@Autowired
private ResultService service;
	
	@PostMapping("/saveresults")
	public void save( @RequestBody @ModelAttribute Results results) {
		service.save(results);
	}
	@GetMapping("/getstudents")
	public Results get( @RequestParam   String id) {
	return	service.get(id);
	}
	@PutMapping("/updateresults")
	public void update(@RequestBody  Results results) {
		service.update(results);
	}
	@DeleteMapping("/deleteresults")
     public void delete(@RequestParam  String id)
     {
		service.delete(id);
	}
	@GetMapping("/findallresults")
	public List<Results> findAllResults() {
		return service.findAllResults();
	}
	

}
