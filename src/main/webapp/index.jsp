<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Sidebar Push Example</title>
  <style>
    body {
      margin: 0;
      font-family: sans-serif;
      overflow-x: hidden; /* prevent horizontal scroll */
    }

    .sidebar {
      position: fixed;
      top: 0;
      left: 0;
      height: 100%;
      width: 250px;
      background-color: #111;
      color: white;
      padding: 1rem;
      transform: translateX(-250px);
      transition: transform 0.3s ease;
      z-index: 1000;
    }

    .sidebar.open {
      transform: translateX(0);
    }

    .content {
      margin-left: 0;
      padding: 2rem;
      transition: margin-left 0.3s ease;
    }

    .content.shifted {
      margin-left: 250px;
    }

    .toggle-btn {
      position: fixed;
      top: 20px;
      left: 20px;
      z-index: 1100;
    }
  </style>
</head>
<body>

  <button class="toggle-btn" onclick="toggleSidebar()">☰ Menu</button>

  <div class="sidebar" id="sidebar">
    <h3>Sidebar</h3>
    <p>Navigation links...</p>
  </div>

  <div class="content" id="content">
    <h1>Welcome to Home Page</h1>
    <p>This is the main content. It should move right when the sidebar is open.</p>
    <p>More content here. Just adding more text to simulate a real page.</p>
    <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur id suscipit justo.</p>
  </div>

  <script>
    function toggleSidebar() {
      const sidebar = document.getElementById('sidebar');
      const content = document.getElementById('content');
      sidebar.classList.toggle('open');
      content.classList.toggle('shifted');
    }
  </script>

</body>
</html>
