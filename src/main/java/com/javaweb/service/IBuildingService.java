package com.javaweb.service;

import java.util.List;
import java.util.Map;

import com.javaweb.model.request.BuildingSearchRequest;
import com.javaweb.model.response.BuildingSearchResponse;

public interface IBuildingService {
	List<BuildingSearchResponse> getBuildingsByRequest(BuildingSearchRequest request);
	List<BuildingSearchResponse> getBuildingsByRequest(Map<String, Object> request);
}
