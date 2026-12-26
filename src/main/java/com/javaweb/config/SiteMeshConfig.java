package com.javaweb.config;

import javax.servlet.DispatcherType;

import org.springframework.boot.web.servlet.FilterRegistrationBean;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import com.opensymphony.module.sitemesh.filter.PageFilter;

@Configuration
public class SiteMeshConfig {

	@Bean
	public FilterRegistrationBean<PageFilter> siteMeshFilter() {
		FilterRegistrationBean<PageFilter> filter = new FilterRegistrationBean<>();
		filter.setFilter(new PageFilter());
		filter.addUrlPatterns("/*");
		filter.setDispatcherTypes(DispatcherType.REQUEST, DispatcherType.FORWARD);
		filter.setName("sitemesh");
		return filter;
	}
}
