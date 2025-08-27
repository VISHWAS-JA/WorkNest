<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Comments | WorkNest</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { 
            font-family: Arial, sans-serif; 
            background: linear-gradient(135deg, #ff9f43, #e17055); 
            min-height: 100vh; 
            display: flex; 
            justify-content: center; 
            align-items: center;
            padding: 20px;
        }
        .container { 
            background: #fff; 
            padding: 40px; 
            border-radius: 12px; 
            width: 700px; 
            box-shadow: 0px 6px 20px rgba(0,0,0,0.2); 
        }
        h1 { 
            text-align: center; 
            margin-bottom: 30px; 
            color: #d35400; 
        }
        textarea { 
            width: 100%; 
            height: 120px; 
            padding: 12px; 
            border: 1px solid #ddd; 
            border-radius: 6px; 
            font-size: 14px;
            resize: vertical;
            margin-bottom: 20px;
            box-sizing: border-box;
        }
        button { 
            width: 100%; 
            padding: 14px; 
            background: #e67e22; 
            border: none; 
            color: #fff; 
            font-weight: bold;
            border-radius: 8px; 
            cursor: pointer; 
            font-size: 16px;
            transition: background 0.3s, transform 0.2s;
        }
        button:hover { 
            background: #d35400; 
            transform: translateY(-2px);
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Comments</h1>
        <form action="comment" method="post">
            <textarea name="comment" placeholder="Write your comment about the task here"></textarea>
            <button type="submit">Post Comment</button>
        </form>
    </div>
</body>
</html>
