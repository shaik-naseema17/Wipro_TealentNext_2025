// Show current date and time
function updateDateTime() {
    document.getElementById("datetime").innerHTML = new Date().toLocaleString();
}
setInterval(updateDateTime, 1000);

// Form validation
function validateForm() {
    let form = document.forms["regForm"];
    let fname = form["fname"].value.trim();
    let lname = form["lname"].value.trim();
    let password = form["password"].value;
    let cpassword = form["cpassword"].value;
    let gender = form["gender"].value;
    let mobile = form["mobile"].value.trim();
    let dob = form["dob"].value.trim();
    let email = form["email"].value.trim();

    // First name
    if (!fname.match(/^[A-Za-z]+$/)) {
        alert("First Name must be characters only");
        return false;
    }
    // Last name
    if (!lname.match(/^[A-Za-z]+$/)) {
        alert("Last Name must be characters only");
        return false;
    }
    // Password
    if (password.length < 6 || password.length > 20) {
        alert("Password must be 6-20 characters");
        return false;
    }
    if (password !== cpassword) {
        alert("Passwords do not match");
        return false;
    }
    // Gender
    if (!gender) {
        alert("Please select gender");
        return false;
    }
    // Mobile format XXX-XXX-XXXX
    if (!mobile.match(/^[0-9]{3}-[0-9]{3}-[0-9]{4}$/)) {
        alert("Mobile must be in XXX-XXX-XXXX format");
        return false;
    }
    // DOB format DD-MM-YYYY
    if (!dob.match(/^[0-9]{2}-[0-9]{2}-[0-9]{4}$/)) {
        alert("DOB must be in DD-MM-YYYY format");
        return false;
    }
    // Email validation
    if (!email.match(/^[^@]+@[^@]+\.[^@]+$/)) {
        alert("Invalid Email address");
        return false;
    }
    return true;
}

// 3 minutes timeout
setTimeout(() => {
    alert("3 mins past");
}, 180000);
