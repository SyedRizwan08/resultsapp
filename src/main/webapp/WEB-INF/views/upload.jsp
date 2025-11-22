<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ include file="navbar.jsp" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Upload Result</title>

<style>
  .slide-in {
    animation: slideIn 0.5s ease-out;
  }

  @keyframes slideIn {
    from {
      transform: translateX(100%);
      opacity: 0;
    }
    to {
      transform: translateX(0);
      opacity: 1;
    }
  }

  .form-container {
    padding: 20px;
    max-width: 500px;
    margin: 30px auto;
    border: 1px solid #ccc;
    border-radius: 8px;
    background-color: #f4f4f4;
  }

  label {
    display: block;
    margin-top: 10px;
  }

  input, button {
    margin-top: 5px;
    padding: 8px;
    width: 100%;
    box-sizing: border-box;
  }

  button {
    margin-top: 15px;
    background-color: lightgreen;
    border: none;
    cursor: pointer;
    font-weight: bold;
  }

  button:hover {
    background-color: #5cb85c;
  }

.overlay {
    display: none; 
    position: fixed;
    top: 0; left: 0;
    width: 100%; height: 100%;
    background-color: rgba(0,0,0,0.4);
    backdrop-filter: blur(6px); 
    justify-content: center;
    align-items: center;
    z-index: 9999;
}

  /* Popup box */
  .popup {
    background: white;
    padding: 25px 35px;
    border-radius: 10px;
    text-align: center;
    box-shadow: 0 4px 20px rgba(0,0,0,0.2);
    font-size: 18px;
    font-weight: bold;
  }

  .popup button {
    margin-top: 15px;
    background-color: #2196F3;
  }

  .popup button:hover {
    background-color: #0b7dda;
  }
.main-content {
    padding: 40px;
    max-width: 600px;
    margin: 50px auto;
    background-color: #f4f4f4;
    border-radius: 10px;
    box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    transition: filter 0.3s ease; 
  }
  
</style>

</head>
<body>

<div class="form-container slide-in main-content"  id="mainContent">
  <h3>Upload Student Result</h3>
  <form action="http://localhost:8080/saveresults" method="post">
    <label>Enter HallTicket NO:</label>
    <input type="text" name="id">

    <label>Enter Name:</label>
    <input type="text" required name="name">

    <label>Enter DOB:</label>
    <input type="date" required="required" name="dob">

    <label>Sub1 marks:</label>
    <input type="text" name="sub1">

    <label>Sub2 marks:</label>
    <input type="text" name="sub2">

    <label>Sub3 marks:</label>
    <input type="text" name="sub3">

    <label>Sub4 marks:</label>
    <input type="text" name="sub4">

    <label>Sub5 marks:</label>
    <input type="text" name="sub5">

    <label>Sub6 marks:</label>
    <input type="text" name="sub6">

    <button type="submit" id="showPopup" >Submit</button>
  </form>
</div>
<div class="overlay" id="popupOverlay">
  <div class="popup">
   Result Submitted Successfully!
    <br>
    <button id="closePopup">Close</button>
  </div>
</div>
<script>
const showBtn = document.getElementById("showPopup");
const overlay = document.getElementById("popupOverlay");
const closeBtn = document.getElementById("closePopup");
const mainContent = document.getElementById("mainContent");
const form = document.querySelector("form");

showBtn.addEventListener("click", function (event) {
  event.preventDefault();

  // Validate all inputs  if any empty, stop here
  const inputs = form.querySelectorAll("input");
  for(let i = 0; i < inputs.length; i++) {
      if(inputs[i].value.trim() === "") {
          alert("Please fill all the fields!");
          return; //  Don't continue
      }
  }

  // If all fields filled  show popup
  overlay.style.display = "flex";
  mainContent.style.filter = "blur(5px)";

  // submit to backend
  fetch(form.action, {
      method: "POST",
      body: new FormData(form)
  })
  .then(res => res.text())
  .then(() => console.log("Saved successfully"))
  .catch(err => console.log("Error:", err));
});

closeBtn.addEventListener("click", () => {
  overlay.style.display = "none";
  mainContent.style.filter = "none";
  form.reset(); // clears all inputs
});
</script>



</body>
</html>
