package com.learning.services;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.learning.Models.Facilitator;
import com.learning.Repository.FacilitatorRepository;

@Component
public class FacilitatorService 
{
	@Autowired
	private FacilitatorRepository facRepo;
	
	public void addFac(Facilitator f)
	{
		facRepo.save(f);
	}
	
	public Facilitator check(String loginId , String pwd)
	{
		return facRepo.findBylogInAndPassword( loginId ,  pwd);
	}
	
	public Facilitator getById(int id)
	{
		return facRepo.findById(id);
	}
}
