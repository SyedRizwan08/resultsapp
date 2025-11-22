<!-- navbar.jsp -->
<!-- No page directive here -->
<!-- No <html>, <head>, or <body> tags here either -->

<!-- Font Awesome CDN for icons -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>
  .navbar {
    background-color: lightgreen;
    display: flex;
    justify-content: space-around;  /* keeps items in one line */
    padding: 10px 20px;
    box-shadow: 0 2px 4px rgba(0,0,0,0.1);
  }

  .navbar a {
    text-decoration: none;
    color: #333;
    font-size: 20px;
    display: flex;
    align-items: center;
    gap: 8px;  /* spacing between icon and text */
    transition: color 0.3s;
  }

  .navbar a:hover {
    color: #007f5f;
  }
</style>

<nav class="navbar">
  <a href="upload"><i class="fas fa-upload"></i>Upload</a>
  <a href="edit"><i class="fas fa-edit"></i>Edit</a>
  <a href="delete"><i class="fas fa-trash-alt"></i>Delete</a>
  <a href="allstudent"><i class="fas fa-users"></i>All Students</a>
</nav>