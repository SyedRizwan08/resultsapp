package com.riz.resultsapp.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import com.riz.resultsapp.dto.Results;

public interface ResultRepository extends JpaRepository<Results, Integer> {
	@Query("select r from Results r where r.id=?1")
  public Results get(String id);
}
