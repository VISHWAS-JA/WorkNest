<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Tasks | WorkNest</title>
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
            padding: 20px;
            text-align: center;
            font-size: 24px;
            font-weight: bold;
            letter-spacing: 1px;
        }
        footer {
            background: #d35400;
            color: #fff;
            text-align: center;
            padding: 10px;
            margin-top: auto;
            font-size: 14px;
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
        h1 { text-align: center; margin-bottom: 25px; color: #d35400; }
        h2 { margin: 20px 0 15px; color: #d35400; font-size: 18px; }
       
        table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
            margin-bottom: 25px;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0px 4px 12px rgba(0,0,0,0.1);
        }
        th {
            background: #e67e22;
            color: white;
            padding: 12px;
            font-size: 14px;
            text-align: left;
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
       
        .form-group { margin-bottom: 15px; }
        .form-group label { display: block; margin-bottom: 5px; color: #333; font-weight: bold; }
        .form-group input, 
        .form-group select, 
        .form-group textarea {
            width: 100%; 
            padding: 10px; 
            border: 1px solid #ddd; 
            border-radius: 6px; 
            font-size: 13px;
        }
        textarea { resize: vertical; min-height: 80px; }
        hr { margin: 25px 0; border: none; border-top: 1px solid #eee; }
       
        .btn {
            display: inline-block;
            padding: 10px 16px;
            background: #e67e22;
            color: white;
            border: none;
            border-radius: 8px;
            text-decoration: none;
            cursor: pointer;
            font-size: 13px;
            font-weight: bold;
            transition: background 0.3s, transform 0.2s;
        }
        .btn:hover {
            background: #d35400; 
            transform: translateY(-2px);
        }
    </style>
</head>
<body>
    <header>WORK NEST</header>
    <div class="container">
        <h1>Manage Tasks</h1>
        
        
        <h2>Add New Task</h2>
        <form action="${pageContext.request.contextPath}/admin/tasks/add" method="post">
            <div class="form-group">
                <label>Title:</label>
                <input type="text" name="title" required>
            </div>
            <div class="form-group">
                <label>Description:</label>
                <textarea name="description" required></textarea>
            </div>
            <div class="form-group">
                <label>Status:</label>
                <select name="status" required>
                    <option value="PENDING">Pending</option>
                    <option value="IN_PROGRESS">In Progress</option>
                    <option value="COMPLETED">Completed</option>
                    <option value="DELAYED">Delayed</option>
                </select>
            </div>
            <div class="form-group">
                <label>Start Date:</label>
                <input type="date" name="startDate" required>
            </div>
            <div class="form-group">
                <label>Due Date:</label>
                <input type="date" name="dueDate" required>
            </div>
            <div class="form-group">
                <label>Assign To:</label>
                <select name="assignedTo" required>
                    <c:forEach var="user" items="${users}">
                        <option value="${user.id}">${user.name} (${user.email})</option>
                    </c:forEach>
                </select>
            </div>
            <button type="submit" class="btn">Add Task</button>
        </form>
        
        <hr>
        
        <h2>All Tasks</h2>
        <table>
            <tr>
                <th>Title</th>
                <th>Description</th>
                <th>Status</th>
                <th>Start Date</th>
                <th>Due Date</th>
                <th>Assigned To</th>
                <th>Actions</th>
            </tr>
            <c:forEach var="task" items="${tasks}">
                <tr>
                    <td>${task.title}</td>
                    <td>${task.description}</td>
                    <td>${task.status}</td>
                    <td>${task.startDate}</td>
                    <td>${task.dueDate}</td>
                    <td>${task.assignedTo.name}</td>
                    <td>
                        <a href="${pageContext.request.contextPath}/admin/tasks/updateStatus?taskId=${task.id}&status=COMPLETED" class="btn">
                            Mark Completed
                        </a>
                    </td>
                </tr>
            </c:forEach>
        </table>
        
        <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn">Back to Dashboard</a>
    </div>
    <footer>© 2025 WORK NEST. All rights reserved.</footer>
</body>
</html>
