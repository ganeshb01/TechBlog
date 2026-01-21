<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>
<%@page import="com.tech.blog.helper.ConnectionProvider" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Tech Blog | Home</title>

    <!-- CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="css/style.css" rel="stylesheet" type="text/css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <style>
        .banner-background
        {
            clip-path: polygon(30% 0%, 70% 0%, 100% 0, 100% 100%, 72% 90%, 40% 100%, 0 88%, 0 0);


        }
    </style>
</head>

<body>
    <!-- Navbar -->
    <%@include file="normal_navbar.jsp" %>

    <!-- Banner -->
    <div class="container-fluid text-white py-5 banner-background primary-background" >
        <div class="container">
            <h3 class="display-3">Welcome To Tech Blog</h3>
            <p class="lead">
                Stay updated with new technologies. Programming is about writing instructions that computers can understand and execute efficiently.
            </p>
            <button class="btn btn-outline-light btn-lg">
                <span class="fa fa-external-link"></span> Start Free
            </button>
            <a href="login_page.jsp" class="btn btn-outline-light btn-lg">
                <span class="fa fa-user-circle fa-spin"></span> Login
            </a>
        </div>
    </div>

    <!-- Cards Section -->
    <main class="container my-5">
        <div class="row mb-2">
            <div class="col-md-4">
                <div class="card">
                    <div class="card-body">
                        <h5 class="card-title">Java Programing </h5>
                        <p class="card-text">Some quick example text to build on the card title and make up the bulk of the content.</p>
                        <a href="#" class="btn btn-primary">Go somewhere</a>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card">
                    <div class="card-body">
                        <h5 class="card-title">Java Programing </h5>
                        <p class="card-text">Some quick example text to build on the card title and make up the bulk of the content.</p>
                        <a href="#" class="btn btn-primary">Go somewhere</a>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card">
                    <div class="card-body">
                        <h5 class="card-title">Java Programing </h5>
                        <p class="card-text">Some quick example text to build on the card title and make up the bulk of the content.</p>
                        <a href="#" class="btn btn-primary">Go somewhere</a>
                    </div>
                </div>
            </div>
        </div>
        <div class="row">
            <div class="col-md-4">
                <div class="card">
                    <div class="card-body">
                        <h5 class="card-title">Java Programing </h5>
                        <p class="card-text">Some quick example text to build on the card title and make up the bulk of the content.</p>
                        <a href="#" class="btn btn-primary">Go somewhere</a>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card">
                    <div class="card-body">
                        <h5 class="card-title">Java Programing </h5>
                        <p class="card-text">Some quick example text to build on the card title and make up the bulk of the content.</p>
                        <a href="#" class="btn btn-primary">Go somewhere</a>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card">
                    <div class="card-body">
                        <h5 class="card-title">Java Programing </h5>
                        <p class="card-text">Some quick example text to build on the card title and make up the bulk of the content.</p>
                        <a href="#" class="btn btn-primary">Go somewhere</a>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <!-- JS -->
    <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
    <script src="js/myjs.js" type="text/javascript"></script>
</body>
</html>
