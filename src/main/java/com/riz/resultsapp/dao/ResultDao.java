package com.riz.resultsapp.dao;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import com.riz.resultsapp.dto.Results;
import com.riz.resultsapp.repository.ResultRepository;

@Repository
public class ResultDao {
	@Autowired
   private ResultRepository repository;
   
	public void save(Results results) {
		repository.save(results);
	}
	
	
	public Results get(String id) {
		return repository.get(id);
	}
	
	public Results update(Results results) {
	   return repository.save(results);
	}
    public void delete(String id) {
       Optional<Results> res=Optional.ofNullable(repository.get(id));
       if(res.isPresent()) {
    	   Results results=res.get();
    	   repository.delete(results);
       }
       
    }
    public List<Results> findallresults() {
	 return	repository.findAll();
	}
   
}
