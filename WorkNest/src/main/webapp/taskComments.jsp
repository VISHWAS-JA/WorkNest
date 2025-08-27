<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Task Comments | WorkNest</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { 
            font-family: Arial, sans-serif; 
            background: linear-gradient(135deg, #ff9f43, #e17055); 
            min-height: 100vh; 
            padding: 20px 0;
            display: flex; 
            justify-content: center;
            align-items: flex-start;
        }
        .container { 
            background: #fff; 
            max-width: 800px; 
            width: 100%;
            padding: 40px; 
            border-radius: 12px; 
            box-shadow: 0px 6px 20px rgba(0,0,0,0.2);
        }
        h1, h2 {
            color: #d35400;
            margin-bottom: 20px;
        }
        form {
            margin-bottom: 40px;
        }
        textarea {
            width: 100%;
            height: 120px;
            padding: 12px;
            border-radius: 8px;
            border: 1px solid #ddd;
            font-size: 14px;
            resize: vertical;
            box-sizing: border-box;
            margin-bottom: 20px;
        }
        button {
            width: 100%;
            padding: 14px;
            background: #e67e22;
            border: none;
            color: white;
            font-weight: bold;
            font-size: 16px;
            border-radius: 8px;
            cursor: pointer;
            transition: background 0.3s, transform 0.2s;
        }
        button:hover {
            background: #d35400;
            transform: translateY(-2px);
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
        .back-btn {
            display: inline-block;
            margin-top: 20px;
            padding: 12px 24px;
            background: #e67e22;
            color: white;
            border-radius: 8px;
            font-weight: bold;
            text-decoration: none;
            cursor: pointer;
            font-size: 14px;
            transition: background 0.3s, transform 0.2s;
        }
        .back-btn:hover {
            background: #d35400;
            transform: translateY(-2px);
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Comments for the task:- ${task.title}</h1>

        <h2>Add Comment</h2>
        <form action="${pageContext.request.contextPath}/user/tasks/comments/add" method="post">
            <input type="hidden" name="taskId" value="${task.id}">
            <textarea name="content" placeholder="Write your comment about the task here" rows="4" required></textarea>
            <button type="submit">Post Comment</button>
        </form>

        <hr>

        <h2>All the Comments</h2>
        <c:forEach var="comment" items="${comments}">
            <div class="comment">
                <div class="comment-header">${comment.user.name}</div>
                <div class="comment-date">${comment.createdAt}</div>
                <div class="comment-content">${comment.content}</div>
            </div>
        </c:forEach>

        <c:if test="${empty comments}">
            <p style="text-align: center; color: #666; font-style: italic;">
                No comments done yet.
            </p>
        </c:if>

        <a href="${pageContext.request.contextPath}/user/tasks" class="back-btn">Back to Tasks</a>
    </div>
</body>
</html>
