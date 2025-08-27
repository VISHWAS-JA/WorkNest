<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Register Page</title>
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    body {
      font-family: Arial, sans-serif;
      background: linear-gradient(135deg, #ff9f43, #e17055);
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

    .register-container {
      flex: 1;
      display: flex;
      justify-content: center;
      align-items: center;
    }

    .register-box {
      background: #fff;
      padding: 30px;
      border-radius: 12px;
      box-shadow: 0px 6px 20px rgba(0,0,0,0.2);
      width: 350px;
      text-align: center;
    }

    .register-box h2 {
      margin-bottom: 20px;
      color: #d35400;
    }

    .register-box input,
    .register-box select {
      width: 100%;
      padding: 12px;
      margin: 10px 0;
      border: 1px solid #ff9f43;
      border-radius: 8px;
      font-size: 14px;
    }

    .register-box input:focus,
    .register-box select:focus {
      outline: none;
      border-color: #e67e22;
      box-shadow: 0 0 5px rgba(230, 126, 34, 0.6);
    }

    .register-box button {
      width: 100%;
      padding: 12px;
      margin-top: 15px;
      border: none;
      background: #e67e22;
      color: #fff;
      font-size: 16px;
      border-radius: 8px;
      cursor: pointer;
      transition: background 0.3s;
    }

    .register-box button:hover {
      background: #d35400;
    }

    .register-box p {
      margin-top: 15px;
      font-size: 14px;
      color: #555;
    }

    .register-box a {
      color: #e67e22;
      text-decoration: none;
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

  <div class="register-container">
    <div class="register-box">
      <h2>Register</h2>
      <form action="register" method="post">
        <input type="text" name="username" placeholder="Username" required>
        <input type="email" name="email" placeholder="Email" required>
        <input type="password" name="password" placeholder="Password" required>
        <select name="role" required>
          <option value="">Select role</option>
          <option value="admin">Admin</option>
          <option value="user">User</option>
        </select>
        <button type="submit">Submit</button>
      </form>
      <p>Already have an account? <a href="login.jsp">Login</a></p>
    </div>
  </div>

  <footer>
    © 2025 WORK NEST. All rights reserved.
  </footer>
</body>
</html>
