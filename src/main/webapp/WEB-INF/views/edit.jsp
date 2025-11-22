<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="true" %>
<%@ include file="navbar.jsp" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Student Details</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f9;
            margin: 0;
            padding: 20px;
        }

        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 25px;
            font-size: 28px;
        }

        /* Search Form */
        #fetchForm {
            background: white;
            padding: 20px;
            border-radius: 10px;
            width: 450px;
            margin: 10px auto;
            box-shadow: 0px 0px 15px rgba(0,0,0,0.1);
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 10px;
        }

        #fetchForm input {
            flex: 1;
            padding: 10px;
            border: 2px solid #007bff;
            border-radius: 6px;
            font-size: 16px;
        }

        #fetchForm button {
            padding: 10px 18px;
            background: #007bff;
            border: none;
            color: white;
            border-radius: 6px;
            cursor: pointer;
            font-size: 16px;
        }

        #fetchForm button:hover { background: #0056b3; }

        /* Result Form Styling */
        #resultForm {
            background: white;
            padding: 25px;
            border-radius: 10px;
            width: 450px;
            margin: 20px auto;
            box-shadow: 0px 0px 15px rgba(0,0,0,0.1);
            animation: fadeIn 0.4s ease-in-out;
        }

        label { font-weight: bold; color: #444; }

        input[type="text"], input[type="date"] {
            width: 100%;
            padding: 10px;
            margin-top: 6px;
            margin-bottom: 12px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 15px;
        }

        #updateBtn {
            width: 100%;
            padding: 12px;
            background: #28a745;
            border: none;
            color: white;
            border-radius: 6px;
            cursor: pointer;
            font-size: 17px;
            font-weight: bold;
        }

        #updateBtn:hover { background: #218838; }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(15px); }
            to { opacity: 1; transform: translateY(0px); }
        }
    </style>
</head>
<body>

    <h2>Student Details</h2>

    <!-- Search Form -->
    <form id="fetchForm">
        <input id="inputId" type="text" placeholder="Enter Student ID" required>
        <button type="submit">Search</button>
    </form>

    <!-- Result Form -->
    <form id="resultForm" style="display:none;">
        <label>UID:</label>
        <input type="text" id="uid" name="id" readonly><br><br>

        <label>Name:</label>
        <input type="text" id="name" name="name"><br><br>

        <label>Date of Birth:</label>
        <input type="date" id="dob" name="dob"><br><br>

        <label>Subject 1:</label>
        <input type="text" id="sub1" name="sub1"><br><br>

        <label>Subject 2:</label>
        <input type="text" id="sub2" name="sub2"><br><br>

        <label>Subject 3:</label>
        <input type="text" id="sub3" name="sub3"><br><br>

        <label>Subject 4:</label>
        <input type="text" id="sub4" name="sub4"><br><br>

        <label>Subject 5:</label>
        <input type="text" id="sub5" name="sub5"><br><br>

        <label>Subject 6:</label>
        <input type="text" id="sub6" name="sub6"><br><br>

        <button type="button" id="updateBtn">Update</button>
    </form>

    <script>
        const form = document.getElementById("fetchForm");
        const input = document.getElementById("inputId");
        const resultForm = document.getElementById("resultForm");
        const updateBtn = document.getElementById("updateBtn");

        // Search student
        form.addEventListener("submit", function(e) {
            e.preventDefault();

            const id = input.value.trim();
            if (!id) {
                alert("Please enter a valid ID!");
                return;
            }

            fetch(`http://localhost:8080/getstudents?id=${id}`)
                .then(response => response.json())
                .then(user => {
                    if (!user) {
                        alert("Student not found!");
                        resultForm.style.display = "none";
                        return;
                    }

                    // Populate form fields
                    document.getElementById("uid").value = user.id;
                    document.getElementById("name").value = user.name;
                    document.getElementById("dob").value = user.dob;
                    document.getElementById("sub1").value = user.sub1;
                    document.getElementById("sub2").value = user.sub2;
                    document.getElementById("sub3").value = user.sub3;
                    document.getElementById("sub4").value = user.sub4;
                    document.getElementById("sub5").value = user.sub5;
                    document.getElementById("sub6").value = user.sub6;

                    resultForm.style.display = "block";
                })
                .catch(err => {
                    console.error("Error fetching data:", err);
                    alert("Error loading data!");
                    resultForm.style.display = "none";
                });
        });

        // Update student
        updateBtn.addEventListener("click", function() {
            const results = {
                id: document.getElementById("uid").value,
                name: document.getElementById("name").value,
                dob: document.getElementById("dob").value,
                sub1: document.getElementById("sub1").value,
                sub2: document.getElementById("sub2").value,
                sub3: document.getElementById("sub3").value,
                sub4: document.getElementById("sub4").value,
                sub5: document.getElementById("sub5").value,
                sub6: document.getElementById("sub6").value
            };

            fetch("http://localhost:8080/updateresults", {
                method: "PUT",
                headers: {
                    "Content-Type": "application/json"
                },
                body: JSON.stringify(results)
            })
            .then(response => {
                if (response.ok) {
                    alert("Student updated successfully!");
                    resultForm.style.display = "none"; // ✅ hide form after update
                } else {
                    alert("Failed to update student.");
                }
            })
            .catch(err => {
                console.error("Error updating data:", err);
                alert("Error updating student!");
            });
        });
    </script>

</body>
</html>