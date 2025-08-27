<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>User Dashboard | WorkNest</title>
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
        footer {
            background: #d35400;
            color: white;
            text-align: center;
            padding: 12px;
            margin-top: 30px;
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
        h1 { 
            text-align: center; 
            margin-bottom: 20px; 
            color: #d35400; 
        }
        .welcome-message {
            text-align: center;
            font-size: 18px;
            margin-bottom: 30px;
            color: #666;
        }
       
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 15px;
            margin-bottom: 30px;
        }
        .stat-card {
            background: linear-gradient(135deg, #ffe0b2, #ffcc80);
            padding: 18px;
            border-radius: 10px;
            box-shadow: 0px 4px 12px rgba(0,0,0,0.1);
            text-align: center;
            transition: transform 0.3s;
        }
        .stat-card:hover { transform: scale(1.04); }
        .stat-card h3 { margin-bottom: 8px; font-size: 14px; color: #d35400; }
        .stat-number { font-size: 22px; font-weight: bold; color: #333; }
        
        .nav-menu {
            display: flex;
            flex-direction: column;
            gap: 15px;
            margin-bottom: 30px;
        }
        .nav-btn {
            display: block;
            padding: 14px;
            background: #e67e22;
            color: white;
            text-align: center;
            text-decoration: none;
            border-radius: 8px;
            font-weight: bold;
            transition: background 0.3s, transform 0.2s;
        }
        .nav-btn:hover { background: #d35400; transform: translateY(-2px); }
        
        h2 {
            margin-top: 30px;
            margin-bottom: 15px;
            color: #d35400;
            font-size: 18px;
        }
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
       
        th:nth-child(2), td:nth-child(2) { width: 40%; } /* Description wider */
        th:nth-child(3), td:nth-child(3) { width: 12%; text-align: center; } /* Status smaller */
        
        .status-badge {
            padding: 4px 8px;
            border-radius: 4px;
            color: white;
            font-weight: bold;
            font-size: 12px;
        }
        .status-pending { background: #ffc107; }
        .status-inprogress { background: #17a2b8; }
        .status-completed { background: #28a745; }
        .status-delayed { background: #dc3545; }
        
        .action-container {
            display: flex;
            gap: 8px;
            align-items: center;
        }
        .status-dropdown {
            padding: 6px;
            border-radius: 4px;
            border: 1px solid #ddd;
        }
        .action-btn {
            padding: 6px 12px;
            border: none;
            border-radius: 4px;
            color: white;
            text-decoration: none;
            font-size: 12px;
            cursor: pointer;
        }
        .btn-comments { background: #FFAE42; }
        .btn-comments:hover { background: #5a6268; }
       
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
        <h1>User Dashboard</h1>
        
        <div class="welcome-message">
            Hello ${user.name}...!!!
        </div>

        <div class="nav-menu">
            <a href="${pageContext.request.contextPath}/user/tasks" class="nav-btn">My Tasks</a>
        </div>

        <h2>Task Statistics</h2>
        <div class="stats-grid">
            <div class="stat-card">
                <h3>Total Tasks</h3>
                <div class="stat-number">${tasks != null ? tasks.size() : 0}</div>
            </div>
            <div class="stat-card">
                <h3>Pending Tasks</h3>
                <div class="stat-number">
                    <c:set var="pendingCount" value="0" />
                    <c:forEach var="task" items="${tasks}">
                        <c:if test="${task.status == 'PENDING'}">
                            <c:set var="pendingCount" value="${pendingCount + 1}" />
                        </c:if>
                    </c:forEach>
                    ${pendingCount}
                </div>
            </div>
            <div class="stat-card">
                <h3>Tasks In Progress</h3>
                <div class="stat-number">
                    <c:set var="progressCount" value="0" />
                    <c:forEach var="task" items="${tasks}">
                        <c:if test="${task.status == 'IN_PROGRESS'}">
                            <c:set var="progressCount" value="${progressCount + 1}" />
                        </c:if>
                    </c:forEach>
                    ${progressCount}
                </div>
            </div>
            <div class="stat-card">
                <h3>Completed Tasks</h3>
                <div class="stat-number">
                    <c:set var="completedCount" value="0" />
                    <c:forEach var="task" items="${tasks}">
                        <c:if test="${task.status == 'COMPLETED'}">
                            <c:set var="completedCount" value="${completedCount + 1}" />
                        </c:if>
                    </c:forEach>
                    ${completedCount}
                </div>
            </div>
        </div>

        <h2>Your Tasks</h2>
        <c:choose>
            <c:when test="${not empty tasks}">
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
                                    <a href="${pageContext.request.contextPath}/user/tasks/comments?taskId=${task.id}" class="action-btn btn-comments">Comments</a>
                                </div>
                            </td>
                        </tr>
                    </c:forEach>
                </table>
            </c:when>
            <c:otherwise>
                <p style="text-align: center; color: #666; font-style: italic;">
                    Tasks are not yet assigned.
                </p>
            </c:otherwise>
        </c:choose>

        <a href="${pageContext.request.contextPath}/logout" class="logout-btn">Logout</a>

    </div>
    <footer>© 2025 WORK NEST. All rights reserved.</footer>
</body>
</html>
