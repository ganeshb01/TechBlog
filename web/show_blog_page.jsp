<%@page import="com.tech.blog.dao.LikeDao"%>
<%@page import="java.text.DateFormat"%>
<%@page import="com.tech.blog.dao.UserDao"%>
<%@page import="com.tech.blog.helper.ConnectionProvider"%>
<%@page import="com.tech.blog.dao.PostDao"%>
<%@page import="com.tech.blog.entities.Post"%>
<%@page import="com.tech.blog.entities.User"%>
<%@page errorPage="error_page.jsp" %>

<%
    User user = (User) session.getAttribute("currentUser");
    if (user == null) {
        response.sendRedirect("login_page.jsp");
        return;
    }

    int postId = Integer.parseInt(request.getParameter("post_id"));
    PostDao d = new PostDao(ConnectionProvider.getConnection());
    Post p = d.getPostByPostId(postId);
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title><%= p.getpTitle() %> | TechBlog</title>

    <!-- CSS -->
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <link href="css/mystyle.css" rel="stylesheet">
</head>

<body>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg navbar-dark primary-background">
    <a class="navbar-brand" href="index.jsp">Tech Blog</a>
    <a class="navbar-brand"href="profile.jsp">CodeWithGanesh</a>

    <div class="collapse navbar-collapse">
        <ul class="navbar-nav ml-auto">
            <li class="nav-item">
                <a class="nav-link"><%= user.getName() %></a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="LogoutServlet">Logout</a>
            </li>
        </ul>
    </div>
</nav>

<!-- MAIN CONTENT -->
<div class="container mt-4">
    <div class="row">
        <div class="col-md-8 offset-md-2">

            <div class="card">
                <div class="card-header primary-background text-white">
                    <h3><%= p.getpTitle() %></h3>
                </div>

                <div class="card-body">
                    <img class="img-fluid mb-3" src="blog_pics/<%= p.getpPic() %>">

                    <%
                        UserDao ud = new UserDao(ConnectionProvider.getConnection());
                    %>

                    <p>
                        <b>Posted by:</b>
                        <%= ud.getUserByUserId(p.getUserId()).getName() %>
                    </p>

                    <p>
                        <b>Date:</b>
                        <%= DateFormat.getDateTimeInstance().format(p.getpDate()) %>
                    </p>

                    <p><%= p.getpContent() %></p>

                    <pre><%= p.getpCode() %></pre>
                </div>

                <!-- ? FIXED LIKE SECTION -->
                <div class="card-footer primary-background text-center">
                    <%
                        LikeDao ld = new LikeDao(ConnectionProvider.getConnection());
                    %>

                    <a href="#!"
                       onclick="doLike(<%= p.getPid() %>, <%= user.getId() %>)"
                       class="btn btn-outline-light btn-sm">

                        <i class="fa fa-thumbs-o-up"></i>
                        <span id="like-counter-<%= p.getPid() %>">
                            <%= ld.countLikeOnPost(p.getPid()) %>
                        </span>
                    </a>

                    <a href="#!" class="btn btn-outline-light btn-sm">
                        <i class="fa fa-commenting-o"></i> 20
                    </a>
                </div>

            </div>
        </div>
    </div>
</div>

<!-- JS -->
<script src="https://code.jquery.com/jquery-3.4.1.min.js"></script>
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/js/bootstrap.min.js"></script>
<script src="js/myjs.js"></script>
<script src="https://code.jquery.com/jquery-3.4.1.min.js"></script>
<script src="js/myjs.js"></script>

</body>
</html>
