<%-- 
    Document   : Aboutus
    Created on : Apr 24, 2019, 4:11:14 PM
    Author     : cpmin
--%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>About Us</title>
        <link rel = "icon" href ="https://res.cloudinary.com/foodproject/image/upload/v1556708011/Logo/food_hub.png">
        <link href="FoodHub.css" rel="Stylesheet">
        <c:import url="Bootstrap link.jsp"></c:import>
        <style>
            *{font-family: 'Montserrat', sans-serif;
}
        .asd1{
            text-align: center;
            font-size: 60px;
            font-family: cursive;
        }
    </style>
    </head>
    <body style="background-color: lightgrey;">
        <c:import url="Navbar.jsp"></c:import>
        <div class="about-main">
        <div class="container">
    <div class="row">
    <div class="col-md-12">
        <h1 class="asd1">--Our Mission--</h1>
        <h3 style="text-align: center;">To provide the most actionable food website</h3>
        </div>
    </div>
    </div>
    <div class="container-fluid">
    <div class="row">
    <div class="col-md-12">
        <h1 style="text-align: center; font-size: 35px;">About us</h1>
        <p style="text-align: center; ">
        In a similar vein to the first two points, make it easy for customers to do the thing they want to do. Online ordering is already widespread and continues to increase in volume across the industry. If you don’t offer online ordering - for takeout and/or delivery - you may be missing out on a huge additional revenue stream. And if you do offer online ordering, make it easy for customers to find it on your website! While online ordering sites like GrubHub and Foodler provide the reach and functionality for online ordering, they also come with big fees. If you have a customer already on your website, take advantage of that and let them order straight through your website. Upper Crust Pizzeria, like many pizzerias, does a lot of business via online orders. They prominently display a button at the top of their website to let visitors quickly and easily place an order.
            Loyalty programs were created to help restaurants reward their best customers and to encourage repeat visits to create new regulars. Consumers estimate a restaurant loyalty program would increase their visit rate to a restaurant by an average of 35%, and when a customer is about to unlock their loyalty reward, they spend 39% more on average. If you have a loyalty program, make it easy for customers to check their status online, like Costa Vida offers through the “<b>Project Food</b>” section of their website.
        </p>
        
        </div>
        </div>
    </div>
    <div class="container">
    <div class="row"><hr/>
    <div class="col-md-12" style="text-align: center;">
        <h2>About This Project</h2>
        <p>This project was created by <b>Brijesh Nagar</b> while doing the NIIT Software Engineering course, with the help of a teacher. I learned a lot of things in this project about how things work.</p>
    </div>
    </div>
    </div>
    

        </div>
        <c:import url="Footer.jsp"></c:import>
    </body>
</html>
