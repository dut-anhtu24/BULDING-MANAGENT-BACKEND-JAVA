<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/common/taglib.jsp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
	<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
	<title>Danh sách tòa nhà</title>
</head>
<body>
<div class="main-content">
	<div class="main-content-inner">
		<div class="breadcrumbs" id="breadcrumbs">
			<script type="text/javascript">
				try { ace.settings.check('breadcrumbs', 'fixed') } catch (e) { }
			</script>

			<ul class="breadcrumb">
				<li>
					<i class="ace-icon fa fa-home home-icon"></i>
					<a href="<c:url value='/admin/home'/>">Trang chủ</a>
				</li>
				<li class="active">Danh sách tòa nhà</li>
			</ul>
		</div>

		<div class="page-content">
			<div class="page-header">
				<h1>
					Danh sách tòa nhà
					<small>
						<i class="ace-icon fa fa-angle-double-right"></i>
						Tìm kiếm &amp; quản lý tòa nhà
					</small>
				</h1>
			</div>

			<div class="row">
				<div class="col-xs-12">
					<div class="widget-box ui-sortable-handle">
						<div class="widget-header">
							<h5 class="widget-title">Tìm Kiếm</h5>
							<div class="widget-toolbar">
								<a href="#" data-action="collapse">
									<i class="ace-icon fa fa-chevron-up"></i>
								</a>
							</div>
						</div>

						<div class="widget-body" style="font-family: 'Times New Roman', Times, serif;">
							<div class="widget-main">
								<form id="listForm" method="GET" action="<c:url value='/admin/building-list'/>">
									<div class="row">
										<div class="form-group">
											<div class="col-xs-12">
												<div class="col-xs-6">
													<label class="name">Tên tòa nhà</label>
													<input type="text" class="form-control" name="name" value="${param.name}">
												</div>
												<div class="col-xs-6">
													<label class="name">Diện tích sàn</label>
													<input type="number" class="form-control" name="floor_area" value="${param.floor_area}">
												</div>
											</div>
										</div>

										<div class="form-group">
											<div class="col-xs-12">
												<div class="col-xs-2">
													<label class="name">Quận</label>
													<select class="form-control" name="districtId">
														<option value="">--Chọn quận hiện có--</option>
														<option value="1">Hải Châu</option>
														<option value="2">Thanh Khê</option>
														<option value="3">Sơn Trà</option>
														<option value="4">Ngũ Hành Sơn</option>
														<option value="5">Cẩm Lệ</option>
														<option value="6">Liên Chiểu</option>
														<option value="7">Hòa Vang</option>
													</select>
												</div>
												<div class="col-xs-5">
													<label class="name">Phường</label>
													<input type="text" class="form-control" name="ward" value="${param.ward}">
												</div>
												<div class="col-xs-5">
													<label class="name">Đường</label>
													<input type="text" class="form-control" name="street" value="${param.street}">
												</div>
											</div>
										</div>

										<div class="form-group">
											<div class="col-xs-12">
												<div class="col-xs-4">
													<label class="name">Số tầng hầm</label>
													<input type="number" class="form-control" name="numberOfBasement" value="${param.numberOfBasement}">
												</div>
												<div class="col-xs-4">
													<label class="name">Hướng</label>
													<input type="text" class="form-control" name="direction" value="${param.direction}">
												</div>
												<div class="col-xs-4">
													<label class="name">Hạng</label>
													<input type="text" class="form-control" name="level" value="${param.level}">
												</div>
											</div>
										</div>

										<div class="form-group">
											<div class="col-xs-12">
												<div class="col-xs-3">
													<label class="name">Diện tích từ</label>
													<input type="number" class="form-control" name="areaFrom" value="${param.areaFrom}">
												</div>
												<div class="col-xs-3">
													<label class="name">Diện tích đến</label>
													<input type="number" class="form-control" name="areaTo" value="${param.areaTo}">
												</div>
												<div class="col-xs-3">
													<label class="name">Giá thuê từ</label>
													<input type="number" class="form-control" name="rentPriceFrom" value="${param.rentPriceFrom}">
												</div>
												<div class="col-xs-3">
													<label class="name">Giá thuê đến</label>
													<input type="number" class="form-control" name="rentPriceTo" value="${param.rentPriceTo}">
												</div>
											</div>
										</div>

										<div class="form-group">
											<div class="col-xs-12">
												<div class="col-xs-5">
													<label class="name">Tên quản lý</label>
													<input type="text" class="form-control" name="managerName" value="${param.managerName}">
												</div>
												<div class="col-xs-5">
													<label class="name">Điện thoại quản lý</label>
													<input type="tel" class="form-control" name="managerPhone" value="${param.managerPhone}">
												</div>
												<div class="col-xs-2">
													<label class="name">Nhân viên</label>
													<select class="form-control" name="staffId">
														<option value="">--Chọn nhân viên phụ trách--</option>
														<option value="1">Nguyễn Văn Hùng</option>
														<option value="2">Lê Minh Đức</option>
														<option value="3">Trần Quốc Nam</option>
														<option value="4">Phạm Đức Long</option>
														<option value="5">Nguyễn Hoàng Sơn</option>
														<option value="6">Võ Thanh Bình</option>
														<option value="7">Đặng Văn Hải</option>
														<option value="8">Nguyễn Quốc Thái</option>
														<option value="9">Lê Hoàng Anh</option>
														<option value="10">Trần Minh Khoa</option>
													</select>
												</div>
											</div>
										</div>

										<div class="form-group">
											<div class="col-xs-12" style="margin-top: 8px;">
												<div class="col-xs-12">
													<label style="margin-right: 12px;">
														<input type="checkbox" name="buildingTypes" value="OFFICE"> Văn phòng
													</label>
													<label style="margin-right: 12px;">
														<input type="checkbox" name="buildingTypes" value="HOUSE"> Nhà nguyên căn
													</label>
													<label style="margin-right: 12px;">
														<input type="checkbox" name="buildingTypes" value="COMMERCIAL"> Mặt bằng kinh doanh
													</label>
													<label style="margin-right: 12px;">
														<input type="checkbox" name="buildingTypes" value="COWORKING"> Coworking Space
													</label>
													<label style="margin-right: 12px;">
														<input type="checkbox" name="buildingTypes" value="SHOPHOUSE"> Shophouse
													</label>
													<label style="margin-right: 12px;">
														<input type="checkbox" name="buildingTypes" value="WAREHOUSE"> Kho bãi
													</label>
												</div>
											</div>
										</div>

										<div class="form-group">
											<div class="col-xs-12" style="margin-top: 10px;">
												<div class="col-xs-12">
													<button type="submit" id="btnSearchBuilding" class="btn btn-xs btn-danger">
														<i class="ace-icon fa fa-search bigger-110"></i>
														Tìm kiếm
													</button>
													<button type="reset" id="btnResetBuilding" class="btn btn-xs btn-default" style="margin-left: 6px;">
														<i class="ace-icon fa fa-refresh bigger-110"></i>
														Xóa bộ lọc
													</button>
												</div>
											</div>
										</div>
									</div>
								</form>
							</div>
						</div>
					</div>
				</div>
			</div>

			<div class="row" style="margin-top: 20px;">
				<div class="col-xs-12">
					<div class="table-responsive">
						<table id="buildingList" class="table table-striped table-bordered table-hover">
							<thead>
								<tr>
									<th>Tên tòa nhà</th>
									<th>Địa chỉ</th>
									<th>Số tầng hầm</th>
									<th>Tên quản lý</th>
									<th>Số điện thoại</th>
									<th>D.T sàn</th>
									<th>D.T trống</th>
									<th>Giá thuê</th>
									<th>Phí dịch vụ</th>
									<th>Phí MG</th>
									<th>Diện tích thuê</th>
								</tr>
							</thead>
							<tbody id="buildingTableBody">
								<tr>
									<td colspan="11" class="text-center">Nhấn "Tìm kiếm" để tải danh sách tòa nhà.</td>
								</tr>
							</tbody>
						</table>
					</div>
				</div>
			</div>
		</div>
	</div>
</div>

<script type="text/javascript">
	(function ($) {
		var apiUrl = "<c:url value='/api/buildings'/>";

		function escapeHtml(value) {
			if (value === null || value === undefined) {
				return "";
			}
			return String(value)
				.replace(/&/g, "&amp;")
				.replace(/</g, "&lt;")
				.replace(/>/g, "&gt;")
				.replace(/"/g, "&quot;")
				.replace(/'/g, "&#39;");
		}

		function buildQueryParams() {
			var params = {};
			$("#listForm").serializeArray().forEach(function (item) {
				if (item.value !== null && item.value.trim() !== "") {
					if (params[item.name] === undefined) {
						params[item.name] = item.value.trim();
					} else {
						params[item.name] = params[item.name] + "," + item.value.trim();
					}
				}
			});
			return params;
		}

		function renderRows(buildings) {
			var $tbody = $("#buildingTableBody");
			$tbody.empty();

			if (!buildings || buildings.length === 0) {
				$tbody.append('<tr><td colspan="11" class="text-center">Không tìm thấy tòa nhà phù hợp.</td></tr>');
				return;
			}

			buildings.forEach(function (b) {
				var row = "<tr>"
					+ "<td>" + escapeHtml(b.name) + "</td>"
					+ "<td>" + escapeHtml(b.address) + "</td>"
					+ "<td>" + escapeHtml(b.numberOfBasement) + "</td>"
					+ "<td>" + escapeHtml(b.managerName) + "</td>"
					+ "<td>" + escapeHtml(b.managerPhone) + "</td>"
					+ "<td>" + escapeHtml(b.floorArea) + "</td>"
					+ "<td>" + escapeHtml(b.empty_area) + "</td>"
					+ "<td>" + escapeHtml(b.rentPrice) + "</td>"
					+ "<td>" + escapeHtml(b.servicePrice) + "</td>"
					+ "<td>" + escapeHtml(b.brokerageFees) + "</td>"
					+ "<td>" + escapeHtml(b.rentArea) + "</td>"
					+ "</tr>";
				$tbody.append(row);
			});
		}

		function loadBuildings() {
			var $tbody = $("#buildingTableBody");
			$tbody.html('<tr><td colspan="11" class="text-center">Đang tải dữ liệu...</td></tr>');

			$.ajax({
				url: apiUrl,
				type: "GET",
				data: buildQueryParams(),
				dataType: "json",
				success: function (data) {
					renderRows(data);
				},
				error: function () {
					$tbody.html('<tr><td colspan="11" class="text-center text-danger">Không thể tải dữ liệu từ API /api/buildings.</td></tr>');
				}
			});
		}

		$("#listForm").on("submit", function (e) {
			e.preventDefault();
			loadBuildings();
		});
	})(jQuery);
</script>
</body>
</html>
