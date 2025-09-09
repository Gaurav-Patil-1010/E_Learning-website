package com.learning.controllers;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;

import com.learning.Models.ContactUs;
import com.learning.services.ContactService;

@Controller
public class HomeController 
{
	@Autowired
	ContactService contactService;
	
	@GetMapping("/")
	public String home()
	{
		return "home";
	}
	
	@GetMapping("/aboutus")
	public String aboutUs()
	{
		return "aboutus";
	}
	
	@GetMapping("/contactus")
	public String contactUs()
	{
		return "contactus";
	}
	
	@PostMapping("/addcontact")
	public String addContact(Model m, ContactUs contactUs)
	{
		if(contactService.addContact(contactUs)!=null)
		{
			m.addAttribute("flag", new Boolean(true));
		}
		return "contactus";
	}
	
	@GetMapping("/contactlist")
	public String contactList(Model m)
	{
		List<ContactUs> li = contactService.getAll();
		m.addAttribute("list" , li);
		return "contactlist";
	}
	
	@GetMapping("/deletecontact/{id}")
	public String deleteContact(@PathVariable int id)
	{
		contactService.delete(id);
		return "redirect:/contactlist";
	}
	
}
