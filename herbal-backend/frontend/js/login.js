document.getElementById("loginForm").addEventListener("submit", function (event) {

    event.preventDefault();

    const email = document.getElementById("email").value.trim();
    const password = document.getElementById("password").value.trim();

    if (email === "admin@gmail.com" && password === "admin123") {

        alert("Login successful!");

        window.location.href = "admin.html";

    } else {

        alert("Invalid email or password");

    }

});