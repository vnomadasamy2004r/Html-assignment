
window.addEventListener("load", function () {

    let name = document.getElementById("studentName");

    let email = document.querySelector("#email");

    let inputs = document.querySelectorAll("input");

    let controls = document.getElementsByClassName("form-control");

    name.addEventListener("focus", function () {
        name.style.borderColor = "blue";
    });

    name.addEventListener("input", function () {
        document.getElementById("nameDisplay").innerHTML =
            "Student Name: " + name.value;
    });

    let dept = document.getElementById("department");

    dept.addEventListener("change", function () {
        document.getElementById("deptDisplay").innerHTML =
            "Department: " + dept.value;
    });
    document.getElementById("studentForm")
        .addEventListener("submit", function (event) {

            event.preventDefault();

            if (name.value.trim() === "" || email.value === "" ||dept.value === "") {
                alert("Please fill all fields");
                return;
            }

            let result = document.getElementById("result");

            result.innerHTML =
                "<h3>Registration Successful!</h3>" +
                "<p>Name: " + name.value + "</p>" +
                "<p>Email: " + email.value + "</p>" +
                "<p>Department: " + dept.value + "</p>";

        });

    console.log(inputs);
    console.log(controls);

});
