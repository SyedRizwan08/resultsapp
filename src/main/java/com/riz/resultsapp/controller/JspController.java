package com.riz.resultsapp.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.riz.resultsapp.dto.Results;
import com.riz.resultsapp.service.ResultService;

@Controller
public class JspController {
	  @Autowired
	    private ResultService service;

//	    @GetMapping("/edit")
//	    public String showEditPage(@RequestParam String id, Model model) {
//
//	        Results r = service.get(id);  // fetch from DB
//
//	        model.addAttribute("student", r);  // send to JSP
//
//	        return "edit";   // opens edit.jsp
//	    }
//	    @GetMapping("/showstudent")
//	    public String showStudent(@RequestParam String id, Model model) {
//
//	        Results r = service.get(id);
//	        model.addAttribute("student", r);
//
//	        return "showstudents"; // opens showstudent.jsp
//	    }
	@GetMapping("/home")
    public String homePage() {
        return "home";   // loads /WEB-INF/jsp/home.jsp
    }
	@GetMapping("/navbar")
	public String navbar() {
		return "navbar";
	}
	@GetMapping("/upload")
	public String upload() {
		return "upload";
	}
	@GetMapping("/edit")
	public String edit() {
		return "edit";
	}
	@GetMapping("/delete")
	public String delete() {
		return "delete";
	}
	@GetMapping("/allstudent")
	public String allstudent() {
		return "allstudent";
	}
	
//	@GetMapping("/ed")
//	public String ed(@RequestParam String id, Model model) {
//	    // Fetch the student result from the service
//	    Results student = service.get(id);
//
//	    // Add it to the model
//	    model.addAttribute("student", student);
//
//	    // Return the JSP page
//	    return "ed";
//	}
	


}
