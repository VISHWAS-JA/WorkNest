<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>My Tasks | WorkNest</title>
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
            font-size: 26px;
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
            margin-bottom: 30px; 
            color: #d35400; 
        }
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
            vertical-align: middle;
        }
        tr:last-child td { border-bottom: none; }
        tr:hover td { background: #fff4e6; }
  
        th:nth-child(2), td:nth-child(2) { width: 40%; }
        th:nth-child(3), td:nth-child(3) { width: 12%; text-align: center; }

        .btn {
            padding: 8px 16px;
            background: #e67e22;
            color: white;
            border: none;
            border-radius: 8px;
            font-weight: bold;
            text-decoration: none;
            cursor: pointer;
            transition: background 0.3s, transform 0.2s;
            display: inline-block;
        }
        .btn:hover {
            background: #d35400;
            transform: translateY(-2px);
        }

        .action-container {
            display: flex;
            gap: 8px;
            align-items: center;
            flex-wrap: nowrap;
        }
        .status-dropdown {
            padding: 6px;
            border-radius: 4px;
            border: 1px solid #ddd;
        }

        .status-badge {
            padding: 4px 8px;
            border-radius: 4px;
            color: white;
            font-weight: bold;
            font-size: 12px;
            display: inline-block;
            min-width: 80px;
            text-align: center;
        }
        .status-pending { background: #ffc107; }
        .status-inprogress { background: #17a2b8; }
        .status-completed { background: #28a745; }
        .status-delayed { background: #dc3545; }
    </style>
    <script>
        function updateTaskStatus(taskId, status) {
            window.location.href = '${pageContext.request.contextPath}/user/tasks/updateStatus?taskId=' + taskId + '&status=' + status;
        }
    </script>
</head>
<body>
    <header>WORK NEST</header>
    <div class="container">
        <h1>My Tasks</h1>

        <table>
            <tr>
                <th>Title</th>
                <th>Description</th>
                <th>Status</th>
                <th>Start Date</th>
                <th>Due Date</th>
                <th>Actions</th>
            </tr>
            <c:forEach var="task" items="${tasks}">
                <tr>
                    <td>${task.title}</td>
                    <td>${task.description}</td>
                    <td>
                        <span class="status-badge
                            <c:choose>
                                <c:when test="${task.status == 'COMPLETED'}">status-completed</c:when>
                                <c:when test="${task.status == 'IN_PROGRESS'}">status-inprogress</c:when>
                                <c:when test="${task.status == 'PENDING'}">status-pending</c:when>
                                <c:otherwise>status-delayed</c:otherwise>
                            </c:choose>">
                            ${task.status}
                        </span>
                    </td>
                    <td>${task.startDate}</td>
                    <td>${task.dueDate}</td>
                    <td>
                        <div class="action-container">
                            <select class="status-dropdown" onchange="updateTaskStatus(${task.id}, this.value)">
                                <option value="PENDING" ${task.status == 'PENDING' ? 'selected' : ''}>Pending</option>
                                <option value="IN_PROGRESS" ${task.status == 'IN_PROGRESS' ? 'selected' : ''}>In Progress</option>
                                <option value="COMPLETED" ${task.status == 'COMPLETED' ? 'selected' : ''}>Completed</option>
                                <option value="DELAYED" ${task.status == 'DELAYED' ? 'selected' : ''}>Delayed</option>
                            </select>
                            <a href="${pageContext.request.contextPath}/user/tasks/comments?taskId=${task.id}" class="btn">View Comments</a>
                        </div>
                    </td>
                </tr>
            </c:forEach>
        </table>

        <a href="${pageContext.request.contextPath}/user/dashboard" class="btn">Back to Dashboard</a>
    </div>
</body>
</html>
