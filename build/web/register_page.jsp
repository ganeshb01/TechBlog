<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Register Page</title>

    <!-- Bootstrap and FontAwesome -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="css/mystyle.css" rel="stylesheet" type="text/css">
    <link href="css/style.css" rel="stylesheet" type="text/css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">

    <style>
        .banner-background {
            clip-path: polygon(30% 0%, 70% 0%, 100% 0, 99% 99%, 66% 98%, 40% 100%, 0 93%, 0 0);
        }
    </style>
</head>
<body>

    <%@include file="normal_navbar.jsp" %>

    <main class="primary-background p-3 banner-background">
        <div class="container">
            <div class="col-md-6 offset-md-3">
                <div class="card">
                    <div class="card-header text-center">
                        <span class="fa fa-3x fa-user-circle"></span> 
                        <h4>Register Here</h4>
                    </div>
                    <div class="card-body">
                        <form id="reg_form" action="RegisterServlet" method="post">
                            <div class="mb-3">
                                <label for="user_name" class="form-label">User Name</label>
                                <input name="user_name" type="text" class="form-control" id="user_name" required>
                            </div>

                            <div class="mb-3">
                                <label for="user_email" class="form-label">Email address</label>
                                <input name="user_email" type="email" class="form-control" id="user_email" required>
                                <div class="form-text">We'll never share your email with anyone else.</div>
                            </div>

                            <div class="mb-3">
                                <label for="user_password" class="form-label">Password</label>
                                <input name="user_password" type="password" class="form-control" id="user_password" required>
                            </div>

                            <div class="mb-3">
                                <label>Select Gender</label><br>
                                <input type="radio" name="gender" value="Male" required> Male
                                <input type="radio" name="gender" value="Female" required> Female
                            </div>

                            <div class="form-group mb-3">
                                <textarea name="about" class="form-control" rows="3" placeholder="Enter About Yourself"></textarea>
                            </div>

                            <div class="mb-3 form-check">
                                <input name="check" type="checkbox" class="form-check-input" id="exampleCheck1" required>
                                <label class="form-check-label" for="exampleCheck1">Agree Terms & Conditions</label>
                            </div>

                            <div class="container text-center" id="loader" style="display: none;">
                                <span class="fa fa-refresh fa-spin fa-3x"></span>
                                <h4>Please Wait ...</h4>
                            </div>

                            <button type="submit" class="btn btn-primary w-100" id="submit-btn">Submit</button>
                        </form>
                    </div>                        
                </div>
            </div>
        </div>
    </main>

    <!-- JS Libraries -->
    <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/sweetalert/2.1.2/sweetalert.min.js"></script>

    <!-- ✅ Ajax Script -->
    <script>
$(document).ready(function () {
    $("#reg_form").on('submit', function (event) {
        event.preventDefault();

        $("#submit-btn").hide();
        $("#loader").show();

        let form = new FormData(this);

        $.ajax({
            url: "RegisterServlet",
            type: "POST",
            data: form,
            processData: false,
            contentType: false,
            success: function (data) {
                $("#submit-btn").show();
                $("#loader").hide();

                console.log("Server response:", data);

                // ✅ Normalize response text
                let result = data.trim().toLowerCase();

                if (result === "done") {
                    swal({
                        title: "Registration Successful!",
                        text: "Redirecting to login page...",
                        icon: "success",
                        button: "OK"
                    }).then(() => {
                        // ✅ Redirect after OK click
                        window.location.href = "login_page.jsp";
                    });
                } else {
                    swal({
                        title: "Registration Failed",
                        text: data,
                        icon: "error",
                        button: "OK"
                    });
                }
            },
            error: function (jqXHR, textStatus, errorThrown) {
                $("#submit-btn").show();
                $("#loader").hide();
                swal({
                    title: "Something went wrong!",
                    text: "Please try again.",
                    icon: "warning",
                    button: "OK"
                });
                console.error("AJAX error:", textStatus, errorThrown);
            }
        });
    });
});
</script>


</body>
</html>
