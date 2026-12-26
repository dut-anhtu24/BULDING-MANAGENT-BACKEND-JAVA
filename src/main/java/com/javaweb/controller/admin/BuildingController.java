package com.javaweb.controller.admin;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.servlet.ModelAndView;

import com.javaweb.model.request.BuildingSearchRequest;

@Controller(value = "buildingControllerOfAdmin")
public class BuildingController {

	@GetMapping(value = "/admin/building-list")
	public ModelAndView buildingList(BuildingSearchRequest buildingSearchRequest) {
		ModelAndView mav = new ModelAndView("admin/building/list");
		mav.addObject("modelSearch", buildingSearchRequest);
		return mav;
	}
}
