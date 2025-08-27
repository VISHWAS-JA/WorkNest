
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Welcome | WorkNest</title>
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    body {
      font-family: Arial, sans-serif;
      background-image: url("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTKWpCpzV3_jnU_jVs4LXhIzp2mGZcP5FCE6Q&s");
      height: 100vh;
      display: flex;
      flex-direction: column;
    }

    header {
      background: #d35400;
      color: #fff;
      padding: 15px;
      text-align: center;
      font-size: 24px;
      font-weight: bold;
      letter-spacing: 1px;
    }

    .welcome-container {
      flex: 1;
      display: flex;
      justify-content: center;
      align-items: center;
      padding: 40px;
    }

    .welcome-box {
      background: #fff;
      padding: 40px;
      border-radius: 12px;
      box-shadow: 0px 6px 20px rgba(0,0,0,0.2);
      width: 70%;
      max-width: 800px;
      text-align: center;
    }

    .welcome-box h1 {
      color: #d35400;
      margin-bottom: 20px;
      font-size: 32px;
    }

    .welcome-box p {
      font-size: 16px;
      color: #555;
      line-height: 1.6;
      margin-bottom: 25px;
    }

    .welcome-box button {
      padding: 12px 25px;
      background: #e67e22;
      border: none;
      color: #fff;
      font-size: 16px;
      border-radius: 8px;
      cursor: pointer;
      transition: background 0.3s;
    }

    .welcome-box button:hover {
      background: #d35400;
    }

    footer {
      background: #d35400;
      color: #fff;
      text-align: center;
      padding: 10px;
      font-size: 14px;
    }
  </style>
</head>
<body>
  <header>
    WORK NEST
  </header>

  <div class="welcome-container">
    <div class="welcome-box">
      <h1>Welcome to WorkNest</h1>
      <p>
        WorkNest is your smart workspace for managing tasks and collaboration between Admins and Users.  
        Designed to streamline productivity, WorkNest ensures smooth task allocation, tracking, and communication.
      </p>
      <button onclick="location.href='login.jsp'">Explore Now</button>
    </div>
  </div>

  <footer>
    © 2025 WORK NEST. All rights reserved.
  </footer>
</body>
</html>
