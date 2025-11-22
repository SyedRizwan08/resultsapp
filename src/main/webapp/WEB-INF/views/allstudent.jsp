<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="true" %>
<%@ include file="navbar.jsp" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>All Results</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f9;
            padding: 20px;
        }
        h2 {
            text-align: center;
            margin-bottom: 20px;
        }
        .controls {
            width: 80%;
            margin: 0 auto 20px auto;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .controls input {
            flex: 1;
            padding: 10px;
            border: 2px solid #007bff;
            border-radius: 6px;
            font-size: 16px;
        }
        .controls button {
            margin-left: 10px;
            padding: 10px 18px;
            background: #007bff;
            border: none;
            color: white;
            border-radius: 6px;
            cursor: pointer;
            font-size: 16px;
        }
        .controls button:hover { background: #0056b3; }

        table {
            border-collapse: collapse;
            width: 80%;
            margin: 0 auto;
            background: white;
            box-shadow: 0px 0px 10px rgba(0,0,0,0.1);
        }
        th, td {
            border: 1px solid #ccc;
            padding: 10px;
            text-align: center;
        }
        th {
            background: #007bff;
            color: white;
        }
        tr:nth-child(even) { background: #f2f2f2; }
        button.remove {
            padding: 6px 12px;
            background: #dc3545;
            border: none;
            color: white;
            border-radius: 4px;
            cursor: pointer;
            font-size: 14px;
        }
        button.remove:hover { background: #c82333; }
    </style>
</head>
<body>

    <h2>All Student Results</h2>

    <!-- Search + Sort Controls -->
    <div class="controls">
        <input type="text" id="searchInput" placeholder="Search by ID or Name">
        <button onclick="sortByName()">Sort by Name</button>
        <button onclick="sortByAge()">Sort by Age</button>
    </div>

    <table>
        <thead>
            <tr>
                <th>UID</th>
                <th>Name</th>
                <th>Date of Birth</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody id="table-body"></tbody>
    </table>

    <script>
        const tbody = document.getElementById("table-body");
        const searchInput = document.getElementById("searchInput");
        let students = []; // store all students

        // Load all students
        fetch('http://localhost:8080/findallresults')
            .then(response => response.json())
            .then(data => {
                students = data;
                renderTable(students);
            })
            .catch(err => {
                console.error("Error fetching results:", err);
                tbody.innerHTML = "<tr><td colspan='4'>Error loading data</td></tr>";
            });

        // Render table rows
        function renderTable(data) {
            tbody.innerHTML = "";
            data.forEach(user => {
                const tr = document.createElement("tr");
                tr.innerHTML = `
                    <td>${user.id}</td>
                    <td>${user.name}</td>
                    <td>${user.dob}</td>
                    <td><button class="remove" onclick="deleteStudent('${user.id}', this)">Remove</button></td>
                `;
                tbody.appendChild(tr);
            });
        }

        // Search filter
        searchInput.addEventListener("keyup", function() {
            const query = searchInput.value.toLowerCase();
            const filtered = students.filter(user =>
                user.id.toString().toLowerCase().includes(query) ||
                user.name.toLowerCase().includes(query)
            );
            renderTable(filtered);
        });

        // Sort by Name
        function sortByName() {
            const sorted = [...students].sort((a, b) =>
                a.name.localeCompare(b.name)
            );
            renderTable(sorted);
        }

        // Sort by Age (DOB ascending = oldest first)
        function sortByAge() {
            const sorted = [...students].sort((a, b) =>
                new Date(a.dob) - new Date(b.dob)
            );
            renderTable(sorted);
        }

        // Delete student
        function deleteStudent(id, btn) {
            if (!confirm("Are you sure you want to delete this student?")) {
                return;
            }

            fetch(`http://localhost:8080/deleteresults?id=${id}`, {
                method: "DELETE"
            })
            .then(response => {
                if (response.ok) {
                    alert("Student deleted successfully!");
                    // Remove from local array
                    students = students.filter(u => u.id !== id);
                    // Remove row from table
                    const row = btn.closest("tr");
                    row.remove();
                } else {
                    alert("Failed to delete student.");
                }
            })
            .catch(err => {
                console.error("Error deleting data:", err);
                alert("Error deleting student!");
            });
        }
    </script>

</body>
</html>