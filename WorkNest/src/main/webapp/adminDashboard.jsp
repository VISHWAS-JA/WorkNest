<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard | WorkNest</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { 
            font-family: Arial, sans-serif; 
            background: linear-gradient(135deg, #ff9f43, #e17055); 
            min-height: 100vh; 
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
        .container { 
            flex: 1;
            max-width: 1200px; 
            margin: 30px auto; 
            background: #fff; 
            padding: 40px; 
            border-radius: 12px; 
            box-shadow: 0px 6px 20px rgba(0,0,0,0.2); 
        }
        h1 { 
            text-align: center; 
            margin-bottom: 20px; 
            color: #d35400; 
        }

        .top-nav {
            display: flex;
            gap: 20px;
            margin-bottom: 30px;
        }
        .nav-section {
            flex: 1;
            display: flex;
            flex-direction: column;
            gap: 15px;
        }
        .top-btn {
            padding: 14px;
            background: #e67e22;
            color: white;
            text-decoration: none;
            border-radius: 8px;
            font-weight: bold;
            text-align: center;
            transition: background 0.3s, transform 0.2s;
        }
        .top-btn:hover { background: #d35400; transform: translateY(-2px); }

        .stats-row {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 15px;
        }
        .dashboard-card {
            background: linear-gradient(135deg, #ffe0b2, #ffcc80);
            padding: 18px;
            border-radius: 10px;
            box-shadow: 0px 4px 12px rgba(0,0,0,0.1);
            text-align: center;
            transition: transform 0.3s;
        }
        .dashboard-card:hover { transform: scale(1.04); }
        .dashboard-card h3 { margin-bottom: 8px; font-size: 14px; color: #d35400; }
        .stats { font-size: 22px; font-weight: bold; color: #333; }

        h2 { margin-top: 30px; margin-bottom: 15px; color: #d35400; font-size: 18px; }

        table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
            margin-bottom: 30px;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0px 4px 12px rgba(0,0,0,0.1);
        }
        th {
            background: #e67e22;
            color: white;
            padding: 12px;
            text-align: left;
            font-size: 14px;
        }
        td {
            padding: 12px;
            background: #fff;
            font-size: 13px;
            border-bottom: 1px solid #f2f2f2;
            color: #444;
        }
        tr:last-child td { border-bottom: none; }
        tr:hover td { background: #fff4e6; }

        .logout-btn {
            display: block;
            margin: 40px auto 0 auto;
            width: 180px;
            text-align: center;
            padding: 12px;
            background: #d35400;
            color: #fff;
            text-decoration: none;
            font-weight: bold;
            border-radius: 8px;
            transition: background 0.3s;
        }
        .logout-btn:hover { background: #b84300; }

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
    <header>WORK NEST</header>

    <div class="container">
        <h1>Admin Dashboard</h1>

        <div class="top-nav">

            <div class="nav-section">
                <a href="${pageContext.request.contextPath}/admin/tasks" class="top-btn">Manage Tasks</a>
                <div class="stats-row">
                    <div class="dashboard-card">
                        <h3>Pending Tasks</h3>
                        <div class="stats">${pendingTasks != null ? pendingTasks.size() : 0}</div>
                    </div>
                    <div class="dashboard-card">
                        <h3>Tasks In Progress</h3>
                        <div class="stats">${inProgressTasks != null ? inProgressTasks.size() : 0}</div>
                    </div>
                </div>
            </div>

            <div class="nav-section">
                <a href="${pageContext.request.contextPath}/admin/comments" class="top-btn">View All Comments</a>
                <div class="stats-row">
                    <div class="dashboard-card">
                        <h3>Completed Tasks</h3>
                        <div class="stats">${completedTasks != null ? completedTasks.size() : 0}</div>
                    </div>
                    <div class="dashboard-card">
                        <h3>Delayed Tasks</h3>
                        <div class="stats">${delayedTasks != null ? delayedTasks.size() : 0}</div>
                    </div>
                </div>
            </div>

        </div>

        <c:if test="${not empty pendingTasks}">
            <h2>Pending Tasks</h2>
            <table>
                <tr>
                    <th>Title</th>
                    <th>Description</th>
                    <th>Assigned To</th>
                    <th>Due Date</th>
                </tr>
                <c:forEach var="task" items="${pendingTasks}">
                    <tr>
                        <td>${task.title}</td>
                        <td>${task.description}</td>
                        <td>${task.assignedTo.name}</td>
                        <td>${task.dueDate}</td>
                    </tr>
                </c:forEach>
            </table>
        </c:if>

        <c:if test="${not empty inProgressTasks}">
            <h2>Tasks In Progress</h2>
            <table>
                <tr>
                    <th>Title</th>
                    <th>Assigned To</th>
                    <th>Due Date</th>
                </tr>
                <c:forEach var="task" items="${inProgressTasks}">
                    <tr>
                        <td>${task.title}</td>
                        <td>${task.assignedTo.name}</td>
                        <td>${task.dueDate}</td>
                    </tr>
                </c:forEach>
            </table>
        </c:if>

        <a href="${pageContext.request.contextPath}/logout" class="logout-btn">Logout</a>
    </div>

    <footer>© 2025 WORK NEST. All rights reserved.</footer>
</body>
</html>
