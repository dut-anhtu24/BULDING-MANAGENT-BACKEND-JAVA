package com.javaweb.service.impl;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.javaweb.builder.BuildingSearchBuilder;
import com.javaweb.converter.BuildingDTOConverter;
import com.javaweb.converter.BuildingSearchBuilderConverter;
import com.javaweb.model.request.BuildingSearchRequest;
import com.javaweb.model.response.BuildingSearchResponse;
import com.javaweb.repository.IBuildingRepository;
import com.javaweb.entity.BuildingEntity;
import com.javaweb.service.IBuildingService;

@Service
public class BuildingService implements IBuildingService {

	@Autowired
	private IBuildingRepository buildingRepository;

	@Autowired
	private BuildingDTOConverter buildingDTOConverter;

	@Autowired
	private BuildingSearchBuilderConverter buildingSearchBuilderConverter;

	@Override
	public List<BuildingSearchResponse> getBuildingsByRequest(BuildingSearchRequest request) {

		return null;
	}

	@Override
	public List<BuildingSearchResponse> getBuildingsByRequest(Map<String, Object> request) {
		BuildingSearchBuilder buildingSearchBuilder = buildingSearchBuilderConverter
														.toBuildingSearchBuilder(request);
		List<BuildingEntity> buildingEntities = buildingRepository.getBuildingsByRequest(buildingSearchBuilder);
		List<BuildingSearchResponse> result = new ArrayList<>();
		for (BuildingEntity building : buildingEntities) {
			BuildingSearchResponse response = buildingDTOConverter.toBuildingSearchResponse(building);
			result.add(response);
		}
		
		return result;
	}

}
