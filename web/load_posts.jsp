<%@page import="com.tech.blog.entities.User"%>
<%@page import="com.tech.blog.dao.LikeDao"%>
<%@page import="com.tech.blog.entities.Post"%>
<%@page import="java.util.List"%>
<%@page import="com.tech.blog.helper.ConnectionProvider"%>
<%@page import="com.tech.blog.dao.PostDao"%>

<div class="row">

<%
    User uuu = (User) session.getAttribute("currentUser");

    PostDao d = new PostDao(ConnectionProvider.getConnection());
    int cid = Integer.parseInt(request.getParameter("cid"));

    List<Post> posts = (cid == 0) ? d.getAllPosts() : d.getPostByCatId(cid);

    for (Post p : posts) {
        LikeDao ld = new LikeDao(ConnectionProvider.getConnection());
%>

<div class="col-md-6 mt-2">
    <div class="card">

        <img class="card-img-top" src="blog_pics/<%= p.getpPic() %>">

        <div class="card-body">
            <b><%= p.getpTitle() %></b>
            <p><%= p.getpContent() %></p>
        </div>

        <div class="card-footer primary-background text-center">

            <!-- ? FIXED LIKE BUTTON -->
            <a href="#!"
               onclick="doLike(<%= p.getPid() %>, <%= uuu.getId() %>)"
               class="btn btn-outline-light btn-sm">

                <i class="fa fa-thumbs-o-up"></i>
                <span id="like-counter-<%= p.getPid() %>">
                    <%= ld.countLikeOnPost(p.getPid()) %>
                </span>
            </a>

            <a href="show_blog_page.jsp?post_id=<%= p.getPid() %>"
               class="btn btn-outline-light btn-sm">
                Read More
            </a>

        </div>
    </div>
</div>

<%
    }
%>
</div>
