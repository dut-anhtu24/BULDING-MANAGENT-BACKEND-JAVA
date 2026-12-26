package com.javaweb.utils;

import java.util.LinkedHashMap;
import java.util.Map;

public enum DistrictCode {
	HAICHAU("Hải Châu"),
	THANHKHE("Thanh Khê"),
	SONTRA("Sơn Trà"),
	NGUHANHSON("Ngũ Hành Sơn"),
	CAMLE("Cẩm Lệ"),
	LIENCHIEU("Liên Chiểu"),
	HOAVANG("Hòa Vang");

	private final String districtName;

	DistrictCode(String districtName) {
		this.districtName = districtName;
	}

	public String getDistrictName() {
		return districtName;
	}

	public static Map<String, String> type() {
		Map<String, String> listType = new LinkedHashMap<>();
		for (DistrictCode item : DistrictCode.values()) {
			listType.put(item.toString(), item.districtName);
		}
		return listType;
	}
}
