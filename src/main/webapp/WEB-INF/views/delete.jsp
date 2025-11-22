<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="true" %>
<%@ include file="navbar.jsp" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Delete Student</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f9;
            padding: 20px;
        }
        h2 { text-align: center; }
        form {
            background: white;
            padding: 20px;
            border-radius: 10px;
            width: 400px;
            margin: 20px auto;
            box-shadow: 0px 0px 10px rgba(0,0,0,0.1);
        }
        input {
            width: 100%;
            padding: 10px;
            margin-bottom: 12px;
            border: 1px solid #ccc;
            border-radius: 6px;
        }
        button {
            width: 100%;
            padding: 12px;
            background: #dc3545;
            border: none;
            color: white;
            border-radius: 6px;
            cursor: pointer;
            font-size: 16px;
            font-weight: bold;
        }
        button:hover { background: #c82333; }
    </style>
</head>
<body>

    <h2>Delete Student</h2>

    <!-- Delete Form -->
    <form id="deleteForm">
        <input id="deleteId" type="text" placeholder="Enter Student ID to delete" required>
        <button type="submit">Delete</button>
    </form>

    <script>
        const deleteForm = document.getElementById("deleteForm");
        const deleteId = document.getElementById("deleteId");

        deleteForm.addEventListener("submit", function(e) {
            e.preventDefault();

            const id = deleteId.value.trim();
            if (!id) {
                alert("Please enter a valid ID!");
                return;
            }

            fetch(`http://localhost:8080/deleteresults?id=${id}`, {
                method: "DELETE"
            })
            .then(response => {
                if (response.ok) {
                    alert("Student deleted successfully!");
                    deleteForm.reset(); // clear the input
                } else {
                    alert("Failed to delete student.");
                }
            })
            .catch(err => {
                console.error("Error deleting data:", err);
                alert("Error deleting student!");
            });
        });
    </script>

</body>
</html>