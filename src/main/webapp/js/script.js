// Form validation for login
function verify() {
    var username = document.getElementById("un").value;
    var password = document.getElementById("pwd").value;

    if(username == "" && password == "") {
        alert("Enter username and password");
        return false;
    } else if(username == "" || username == null) {
        alert("Enter username");
        return false;
    } else if(password == "" || password == null) {
        alert("Enter password");
        return false;
    }
    return true;
}

// Auto hide messages after 3 seconds
window.onload = function() {
    var msg = document.querySelector(".msg");
    var err = document.querySelector(".error");
    if(msg) {
        setTimeout(function() {
            msg.style.display = "none";
        }, 3000);
    }
    if(err) {
        setTimeout(function() {
            err.style.display = "none";
        }, 3000);
    }
}