package com.riz.resultsapp.service;


import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.riz.resultsapp.dao.ResultDao;
import com.riz.resultsapp.dto.Results;

@Service
public class ResultService {
	@Autowired
private ResultDao dao;
public void save(Results results) {
	dao.save(results);
}
public Results get(String id) {
	Results  ResultsDb   = dao.get(id);
	if (ResultsDb!=null) {
		return ResultsDb;
	}else {
		return null;
	}
}
  public Results update(Results results) {
	Results resultsdb=dao.get(results.getId());
	if (resultsdb!=null) {
		return dao.update(results);
	}
	else {
		return null;
	}
}
  public void delete(String id) {
	Results resultDb=  dao.get(id);
	if(resultDb!=null) {
		dao.delete(id);
	}
	
  }
  public List<Results> findAllResults() {
	return dao.findallresults();
}
}
