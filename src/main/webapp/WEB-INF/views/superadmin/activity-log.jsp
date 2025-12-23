<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">

<head>


    <title>Lịch sử hoạt động</title>

    <!-- =======================================================
    * Template Name: NiceAdmin
    * Template URL: https://bootstrapmade.com/nice-admin-bootstrap-admin-html-template/
    * Updated: Apr 20 2024 with Bootstrap v5.3.3
    * Author: BootstrapMade.com
    * License: https://bootstrapmade.com/license/
    ======================================================== -->
</head>

<body>

<%@ include file="/WEB-INF/views/superadmin/layout/header.jsp" %>

<main id="main" class="main">
    <section class="section">
        <table class="table table-bordered table-striped">
            <thead class="table-light">
            <tr>
                <th>ID</th>
                <th>Người dùng</th>
                <th>Hành động</th>
                <th>Module</th>
                <th>Mô tả</th>
                <th>Địa chỉ IP</th>
                <th>Thiết bị sử dụng</th>
                <th>Thời gian</th>
            </tr>
            </thead>
            <tbody id="activityBody"></tbody>
        </table>

        <ul id="pagination" class="pagination mt-3"></ul>

    </section>
</main>


<!-- End #main -->

<!-- ======= Footer ======= -->
<%@ include file="layout/footer.jsp"%><!-- End Footer -->

<a href="#" class="back-to-top d-flex align-items-center justify-content-center"><i class="bi bi-arrow-up-short"></i></a>

<!-- Vendor JS Files -->
<%@include file ="layout/script.jsp"%>
<script src="../../../superadmin/assets/js/activitylog.js"></script>
</body>

</html>



