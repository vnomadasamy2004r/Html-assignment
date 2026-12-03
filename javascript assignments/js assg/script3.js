
let container = document.getElementById("productContainer");
let products = document.getElementsByTagName("p");
let items = document.querySelectorAll(".product");

container.addEventListener("click", function(event) {
    if (event.target.classList.contains("product")) {
        event.target.classList.toggle("selected");
    }
});

container.addEventListener("dblclick", function(event) {

    if (event.target.classList.contains("product")) {
        event.target.remove();
        showCount();
    }
});
container.addEventListener("mouseover", function(event) {

    if (event.target.classList.contains("product")) {
        event.target.style.color = "lightgrey";
    }
});

container.addEventListener("mouseout", function(event) {

    if (event.target.classList.contains("product")) {
        event.target.style.color = "black";
    }
});

function addProduct() {

    let name = document.getElementById("productName").value;
    let newproduct = document.createElement("p");

    newproduct.className = "product";
    newproduct.innerText = name;

    container.append(newproduct);
    container.appendChild(document.createTextNode(""));

    document.getElementById("productName").value = "";
    showCount();
}
function addFirst() {

    let name = document.getElementById("productName").value;

    if (name === "") {
        alert("Enter product name");
        return;
    }
    let newproduct = document.createElement("p");

    newproduct.className = "product";
    newproduct.textContent = name;
    container.prepend(newproduct);

    document.getElementById("productName").value = "";
    showCount();
}

container.addEventListener("click", function(event) {
    if (event.target.classList.contains("product")) {
        let previous = event.target.previousElementSibling;
        let next = event.target.nextElementSibling;

        console.log("Previous:", previous);
        console.log("Next:", next);
    }
});

console.log("First Product:", container.firstElementChild.innerText);
console.log("Last Product:", container.lastElementChild.innerText);
console.log("First Child:", container.children[0].innerText);
console.log("Second Child:", container.children[1].innerText);
console.log("Parent:", container.children[0].parentElement);

function showCount() {

    let total = container.querySelectorAll(".product").length;

    document.getElementById("result").innerHTML =
        "Total Products: " + total;
}

showCount();
