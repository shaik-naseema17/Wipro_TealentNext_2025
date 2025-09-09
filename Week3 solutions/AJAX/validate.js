function checkEmail() {
    let email = document.getElementById("email").value;
    let msg = document.getElementById("emailMsg");

    // Email pattern validation
    let pattern = /^[^@\s]+@[^@\s]+\.[^@\s]+$/;
    if (!pattern.test(email)) {
        msg.innerHTML = "Invalid email-id!";
        return;
    }

    // AJAX request to server
    let xhr = new XMLHttpRequest();
    xhr.onreadystatechange = function() {
        if (xhr.readyState === 4 && xhr.status === 200) {
            msg.innerHTML = xhr.responseText;
        }
    };
    xhr.open("GET", "CheckEmailServlet?email=" + encodeURIComponent(email), true);
    xhr.send();
}

function validateRegistration() {
    let msg = document.getElementById("emailMsg").innerHTML;
    if (msg.includes("exists") || msg.includes("Invalid")) {
        alert("Please fix email issues before submitting.");
        return false;
    }
    return true;
}
