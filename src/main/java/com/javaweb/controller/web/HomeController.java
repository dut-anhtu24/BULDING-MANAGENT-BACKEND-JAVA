package com.javaweb.controller.web;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.servlet.ModelAndView;

import com.javaweb.model.request.BuildingSearchRequest;
import com.javaweb.utils.DistrictCode;

@Controller(value = "homeControllerOfWeb")
public class HomeController {

	@GetMapping(value = "/")
	public ModelAndView root() {
		return new ModelAndView("redirect:/trang-chu");
	}

	@RequestMapping(value = "/trang-chu", method = RequestMethod.GET)
	public ModelAndView homePage(BuildingSearchRequest buildingSearchRequest) {
		ModelAndView mav = new ModelAndView("web/home");
		mav.addObject("modelSearch", buildingSearchRequest);
		mav.addObject("districts", DistrictCode.type());
		return mav;
	}

	@GetMapping(value = "/gioi-thieu")
	public ModelAndView introduceBuilding() {
		return new ModelAndView("web/introduce");
	}

	@GetMapping(value = "/san-pham")
	public ModelAndView buildingList() {
		return new ModelAndView("web/list");
	}

	@GetMapping(value = "/tin-tuc")
	public ModelAndView news() {
		return new ModelAndView("web/news");
	}

	@GetMapping(value = "/lien-he")
	public ModelAndView contact() {
		return new ModelAndView("web/contact");
	}

	@RequestMapping(value = "/login", method = RequestMethod.GET)
	public ModelAndView login() {
		return new ModelAndView("login");
	}

	@RequestMapping(value = "/access-denied", method = RequestMethod.GET)
	public ModelAndView accessDenied() {
		return new ModelAndView("redirect:/login?accessDenied");
	}

	@RequestMapping(value = "/logout", method = RequestMethod.GET)
	public ModelAndView logout() {
		return new ModelAndView("redirect:/trang-chu");
	}
}
