
window.addEventListener("load", function () {

    let email = document.querySelector("#email");
    let inputs = document.querySelectorAll("input");
    let controls = document.getElementsByClassName("form-control");

    let name = document.getElementById("studentName");
        name.addEventListener("focus", function () {
        name.style.borderColor = "blue";
    });

        name.addEventListener("input", function () {
        document.getElementById("displayname").innerHTML =
            "Student Name: " + name.value;
    });

    let dept = document.getElementById("department");

        dept.addEventListener("change", function () {
        document.getElementById("displaydept").innerHTML =
            "Department: " + dept.value;
    });

        document.getElementById("studentForm")
        .addEventListener("submit", function (event) {

            event.preventDefault();

            if (name.value.trim() === "" || email.value === "" ||
                dept.value === "") {
                alert("Please fill all fields");
                return;
            }

          
            let result = document.getElementById("result");

            result.innerHTML += `<h3>Registration Successful!</h3>
           <p>Student name:${name.value}</p>
           <p>Student email:${email.value}</p>
           <p>Student department:${dept.value}</p>
           <hr>`;

        });

             console.log(inputs);
             console.log(controls);

});
