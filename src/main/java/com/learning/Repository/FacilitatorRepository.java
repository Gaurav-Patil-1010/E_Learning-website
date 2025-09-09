package com.learning.Repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import com.learning.Models.Facilitator;


@Repository
public interface FacilitatorRepository extends JpaRepository<Facilitator, Integer>
{
	@Query(value = "SELECT * FROM facilitators WHERE login_id = ? AND password = ?" , nativeQuery = true)	
	public Facilitator findBylogInAndPassword(String loginId , String password);
	
	public Facilitator findById(int id);
}
