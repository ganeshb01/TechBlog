function doLike(pid, uid) {

    console.log("pid:", pid, "uid:", uid);

    $.ajax({
        url: "LikeServlet",
        type: "POST",
        data: {
            pid: pid,
            uid: uid,
            operation: "like"
        },
        success: function (data) {

            if (data.trim() === "true") {
                let counter = $("#like-counter-" + pid);
                let c = parseInt(counter.text());
                counter.text(c + 1);
            } else {
                alert("Already liked this post");
            }
        },
        error: function () {
            alert("Error while liking post");
        }
    });
}
