<%-- 
    Document   : Contactus
    Created on : Apr 24, 2019, 4:10:55 PM
    Author     : cpmin
--%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Contact Us</title>
        <c:import url="Bootstrap link.jsp"></c:import>
        <link rel = "icon" href ="https://res.cloudinary.com/foodproject/image/upload/v1556708011/Logo/food_hub.png">
        <link href="FoodHub.css" rel="Stylesheet">
        <style>
            *{font-family: 'Montserrat', sans-serif;
}
        .navbar{
            border-radius: 0px;
        }
        #asd{
            padding: 0px;
            margin-top: -20px;
        }
        #asd1{
            padding-top: 30px;
            padding-bottom: 35px;
        }
    </style>

    </head>
    <body>
        <c:import url="Navbar.jsp"></c:import>
        
        <div class="container-fluid hero" id="asd">
  <div class="row">
    <div class="col-md-12">
      <img src="https://res.cloudinary.com/foodproject/image/upload/v1521093030/Images/contact_1.jpg" width="100%">        
      </div>
    </div>
</div>

        <div class="container-fluid hero" style="background-image: url(https://res.cloudinary.com/foodproject/image/upload/v1521093047/Images/paper.jpg)" id="asd1">
  <div class="row">
      <div class="col-xs-12 contact-row">
      <div class="contact-box">
      <h1 style="text-align: center;">Contact Us</h1>
      <form id="contactForm" onsubmit="document.getElementById('formNote').style.display='block'; return false;">
          <h5>First Name:</h5>
          <input type="text" class="form-control" placeholder="Enter first name" required>
          <h5>Last Name:</h5>
          <input type="text" class="form-control" placeholder="Enter last name">
          <h5>Email Id:</h5>
          <input type="email" class="form-control" placeholder="Enter email" required>
          <h5>Contact No.</h5>
          <input type="tel" class="form-control" placeholder="Enter contact number">
          <h5>Location</h5>
          <select name="Country" class="form-control">
            <option value="India">India</option>
            <option value="Meethapur Village">Meethapur Village</option>
            <option value="Madanpur Village">Madanpur Village</option>
            <option value="Dubai">Dubai</option>
          </select>
          <br>
          <input type="submit" value="Submit" class="btn btn-success btn-block">
          <p id="formNote" class="alert alert-info" style="display:none; margin-top:10px;">This is a demo form, so your message was not sent.</p>
      </form>
      </div>
      <img src="https://res.cloudinary.com/foodproject/image/upload/v1521093031/Images/contact-us2.jpg" alt="contact" class="contact-image">
      </div>
    </div>
</div>

        <c:import url="Footer.jsp"></c:import>
    </body>
</html>
