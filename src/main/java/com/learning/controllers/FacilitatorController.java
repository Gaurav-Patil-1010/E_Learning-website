package com.learning.controllers;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import com.learning.Models.Facilitator;
import com.learning.services.FacilitatorService;

@Controller
public class FacilitatorController 
{
	@Autowired
	private FacilitatorService facService;
	
	@GetMapping("/facilitatorsignup")
	public String facSignUp()
	{
		return "facilitatorsignup";
	}
	
	@GetMapping("/facilitatorsignin")
	public String facSignIn()
	{
		return "facilitatorsignin";
	}
	
	@PostMapping("/addfacilitator")
	public String addFacilitator(Model m,Facilitator f)
	{
		facService.addFac(f);
		m.addAttribute("check" , new Boolean(true));
	    return "facilitatorsignup";
	}
	
	@PostMapping("/faccheck")
	public String facSignInCheck(@RequestParam("loginId") String LoginId , @RequestParam("pwd") String pwd, Model m)
	{
		Facilitator result = facService.check(LoginId, pwd);
		
		if(result!=null)
		{
			m.addAttribute("facilitatorId" , result.getId());
			return "facilitator";
		}
		m.addAttribute("flag" , "false");
		return "facilitatorsignin";
	}
	
	@GetMapping("/profile/{facilitatorId}")
	public String profilepage(Model m , @PathVariable int facilitatorId)
	{
		Facilitator f = facService.getById(facilitatorId);
		facService.addFac(f);
		m.addAttribute("data",f);
		return "facilitatorprofile";
	}
	
	@PostMapping("/updatefacilitatorprofile")
	public String updateFacilitator(Facilitator f , Model m)
	{
		facService.addFac(f);
		Facilitator result = facService.getById(f.getId());
		m.addAttribute("flag", new Boolean(true));
		m.addAttribute("data", result);
		return "facilitatorprofile";
	}
}
