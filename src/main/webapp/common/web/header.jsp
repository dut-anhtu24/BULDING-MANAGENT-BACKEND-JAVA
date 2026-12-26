<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/common/taglib.jsp" %>
<nav class="navbar-expand-lg navbar-dark fixed-top">
    <div class="row navbar">
        <div class="col-12 col-md-3">
            <div class="logo">
                <a href="<c:url value='/trang-chu'/>">
                    <img src="https://bizweb.dktcdn.net/100/328/362/themes/894751/assets/logo.png?1676257083798"
                         alt="">
                </a>
            </div>
        </div>
        <div class="col-12 col-md-6">
            <div class="item-menu">
                <div class="nav nav1">
                    <div class="nav-item p-2">
                        <a class="nav-item-link" href="<c:url value='/trang-chu'/>">
                            <span style="color: var(--primary-color);">Trang chủ</span>
                        </a>
                    </div>
                    <div class="nav-item p-2">
                        <a href="<c:url value='/gioi-thieu'/>">
                            <span style="color: var(--primary-color);">Giới thiệu</span>
                        </a>
                    </div>
                    <div class="nav-item p-2">
                        <a href="<c:url value='/san-pham'/>">
                            <span style="color: var(--primary-color);">Sản phẩm</span>
                        </a>
                    </div>
                    <div class="nav-item p-2">
                        <a href="<c:url value='/tin-tuc'/>">
                            <span style="color: var(--primary-color);">Tin tức</span>
                        </a>
                    </div>
                    <div class="nav-item p-2">
                        <a href="<c:url value='/lien-he'/>">
                            <span style="color: var(--primary-color);">Liên hệ</span>
                        </a>
                    </div>
                </div>
            </div>
        </div>
        <div class="collapse navbar-collapse" id="navbarResponsive">
            <ul class="navbar-nav ml-auto">
                <li class="nav-item"><a class="nav-link" href="<c:url value='/admin/building-list'/>">Quản trị</a></li>
                <li class="nav-item"><a class="nav-link" href="<c:url value='/login'/>">Đăng nhập</a></li>
                <li class="nav-item"><a class="nav-link" href="#">Đăng ký</a></li>
            </ul>
        </div>
    </div>
</nav>
