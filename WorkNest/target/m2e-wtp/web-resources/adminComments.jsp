<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>All Comments | WorkNest</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #ff9f43, #e17055);
            min-height: 100vh;
            padding: 20px 0;
            display: flex;
            justify-content: center;
        }
        .container {
            max-width: 1000px;
            width: 100%;
            background: #fff;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0px 6px 20px rgba(0,0,0,0.2);
        }
        h1 {
            text-align: center;
            margin-bottom: 35px;
            color: #d35400;
            font-size: 28px;
        }
        .comment {
            background: #fff4e6;
            border-radius: 10px;
            padding: 18px 20px;
            margin-bottom: 20px;
            box-shadow: 0px 2px 6px rgba(211, 84, 0, 0.1);
            transition: box-shadow 0.2s ease;
        }
        .comment:hover {
            box-shadow: 0px 4px 14px rgba(211, 84, 0, 0.3);
        }
        .comment-header {
            font-weight: bold;
            color: #d35400;
            font-size: 16px;
            margin-bottom: 6px;
        }
        .comment-task {
            font-style: italic;
            color: #666;
            margin-bottom: 6px;
            font-size: 14px;
        }
        .comment-date {
            font-size: 12px;
            color: #999;
            margin-bottom: 10px;
        }
        .comment-content {
            font-size: 14px;
            color: #444;
            white-space: pre-wrap;
        }
        .btn {
            display: inline-block;
            padding: 12px 24px;
            background: #e67e22;
            color: white;
            border-radius: 8px;
            font-weight: bold;
            text-decoration: none;
            cursor: pointer;
            font-size: 14px;
            transition: background 0.3s, transform 0.2s;
            margin: 30px auto 0 auto;
            text-align: center;
            display: block;
            width: 180px;
        }
        .btn:hover {
            background: #d35400;
            transform: translateY(-2px);
        }
        p.no-comments {
            text-align: center;
            color: #666;
            font-style: italic;
            margin-top: 20px;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>All Comments</h1>
        
        <c:forEach var="comment" items="${comments}">
            <div class="comment">
                <div class="comment-header">${comment.user.name}</div>
                <div class="comment-task">On the task :- ${comment.task.title}</div>
                <div class="comment-date">${comment.createdAt}</div>
                <div class="comment-content">${comment.content}</div>
            </div>
        </c:forEach>
        
        <c:if test="${empty comments}">
            <p class="no-comments">No comments done yet.</p>
        </c:if>
        
        <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn">Back to my Dashboard</a>
    </div>
</body>
</html>
