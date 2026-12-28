<%@page import="com.mycompany.ecommproj.model.Product"%>
<%@page import="java.util.List"%>
<%@page import="com.mycompany.ecommproj.impl.ProductDAOImpl"%>
<%@page import="com.mycompany.ecommproj.dao.ProductDAO"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%
    ProductDAO pdao = new ProductDAOImpl();
    List<Product> all = pdao.getProduct();
    request.setAttribute("allProducts", all);
    request.setAttribute("productMap", pdao.getProductMap(all));
    request.setAttribute("categories", new String[]{"Popular", "Meals", "Beverages", "Desserts"});
%>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Menu</title>
        <link rel = "icon" href ="https://res.cloudinary.com/foodproject/image/upload/v1556708011/Logo/food_hub.png"> 
        <link href="FoodHub.css" rel="Stylesheet">

        <c:import url="Bootstrap link.jsp"></c:import>
        <style>
            
            * {box-sizing: border-box;font-family: 'Montserrat', sans-serif;
}
            .layout { flex: 1 0 auto; display: flex; align-items: stretch; margin-top: -20px; }
            .tab { background-color: #FFC300; width: 30%; }
            .menu-logo { margin: 15px auto; }
            .tab input { width: 90%; margin: auto; }
            .menu-content { width: 70%; }
            .tabcontent { padding: 0 12px; border-bottom: 1px solid #ccc; }
            .product-list { display: flex; flex-wrap: wrap; justify-content: center; }
            .product-card { width: 250px; max-width: 100%; margin: 10px; padding: 10px; text-align: center; word-wrap: break-word; }
            .product-card img { width: 100%; height: 180px; object-fit: cover; }
            @media (max-width: 767px) {
                .layout { display: block; }
                .tab, .menu-content { width: 100%; }
                .tab { padding-bottom: 5px; }
                .menu-logo { max-height: 100px; }
                .sidetabbar { display: flex; flex-wrap: wrap; justify-content: center; }
            }
            .sidetabbar {
                list-style-type: none;
                padding: 20px;
            }
            .sidetabbar li, .sidetabbar a{
                padding: 8px 16px;
                font-size: 20px;
            }
            .sidetabbar li:hover{
               background-color: #FFCB1E;
            }

            

        </style>
    </head>
    <body>
    <c:import url="Navbar.jsp"></c:import>
    
    <div class="layout">
       <div class="tab">
            <img src="https://res.cloudinary.com/foodproject/image/upload/v1523024637/Logo/logo.png" class="img-responsive menu-logo" alt="logo">
            <input type="search" id="search" placeholder="Search items...." class="form-control">
        <ul class="sidetabbar">
            <c:forEach items="${categories}" var="cat">
            <li><a href="?catName=${cat}" style="text-decoration: none;color: black;">${cat}</a></li>
            </c:forEach>
        </ul>
        </div>

        <div class="menu-content">
        <c:forEach items="${categories}" var="cat">
        <c:if test="${empty param.catName or param.catName == cat}">
        <c:set var="items" value="${cat == 'Popular' ? allProducts : productMap[cat]}"></c:set>
        <div id="${cat}" class="tabcontent">
            <h3 style="text-align: center;font-family: cursive; color: red;">${cat}</h3>
            <hr/>
            <div class="product-list">
            <c:forEach items="${items}" var="product">
                <div class="product-card">
                    <img class="img img-thumbnail" src="${product.getImageUrl()}" alt="${product.getName()}">
                    <p title="${product.getDescription()}">${product.getName()}</p>
                    <h4>${product.getPrice()}</h4>
                    <a class="btn btn-success" href="ViewSingleProduct.jsp?id=${product.getId()}">Buy</a>
                </div>
            </c:forEach>
            <c:if test="${empty items}"><p>No items in this category yet.</p></c:if>
            </div>
        </div>
        </c:if>
        </c:forEach>
        </div>

        <script>
            $("#search").on("input", function () {
                var q = this.value.toLowerCase();
                $(".product-card").each(function () {
                    $(this).toggle($(this).find("p").text().toLowerCase().indexOf(q) !== -1);
                });
            });
        </script>
    </div>


<c:import url="Footer.jsp"></c:import>
    </body>
</html>