
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page isErrorPage="true" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Sorry ! Something Want Wrong </title>
        
        <!-- Bootstrap and FontAwesome -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">

    <link href="css/style.css" rel="stylesheet" type="text/css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">

    <style>
        .banner-background {
            clip-path: polygon(30% 0%, 70% 0%, 100% 0, 99% 99%, 66% 98%, 40% 100%, 0 93%, 0 0);
        }
    </style>
        
    </head>
    <body>
        <div class="container text-center"> 
            <img src="img/error-404.png" class="img-fluid" alt="Error Image"/>
            <h3 class="display-3"> Sorry ! Something Want Wrong ...</h3>     
            <%= exception %>
            <a href="index.jsp" class="btn text-white primary-background btn-lg mt-3" >Home</a>
        </div>
    </body>
</html>
