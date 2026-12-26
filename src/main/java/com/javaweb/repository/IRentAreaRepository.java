package com.javaweb.repository;

import java.util.List;

import com.javaweb.entity.RentAreaEntity;

public interface IRentAreaRepository {
	List<RentAreaEntity> getValueByBuildingId(Long id);
}
