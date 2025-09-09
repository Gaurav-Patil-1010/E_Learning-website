package com.learning.services;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.learning.Models.ContactUs;
import com.learning.Repository.ContactRepository;

@Service
public class ContactService 
{
	@Autowired
	ContactRepository conRepo;
	
	public ContactUs  addContact(ContactUs contactUs)
	{
		return conRepo.save(contactUs);
	}
	
	public List<ContactUs> getAll()
	{
		return conRepo.findAll();
	}
	
	public void delete(int id)
	{
		conRepo.deleteById(id);
	}
}
