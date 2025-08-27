<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Tasks | WorkNest</title>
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
            color: white;
            text-align: center;
            padding: 10px;
            margin-top: auto;
            font-size: 14px;
        }
        .container { 
            flex: 1;
            max-width: 900px; 
            margin: 30px auto; 
            background: #fff; 
            padding: 40px; 
            border-radius: 12px; 
            box-shadow: 0px 6px 20px rgba(0,0,0,0.2); 
        }
        h1 { 
            text-align: center; 
            margin-bottom: 25px; 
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
        }
        tr:last-child td { border-bottom: none; }
        tr:hover td { background: #fff4e6; }
        /* Button styled same as user dashboard */
        .btn {
            display: inline-block;
            padding: 12px 20px;
            background: #e67e22;
            color: white;
            text-align: center;
            text-decoration: none;
            border-radius: 8px;
            font-weight: bold;
            transition: background 0.3s, transform 0.2s;
            cursor: pointer;
            margin-top: 20px;
            width: 100%;
        }
        .btn:hover { background: #d35400; transform: translateY(-2px); }
    </style>
</head>
<body>
    <header>WORK NEST</header>
    <div class="container">
        <h1>Tasks</h1>
        <table>
            <tr>
                <th>Task</th>
                <th>Status</th>
                <th>Due Date</th>
            </tr>
            <tr>
                <td>Sample Task</td>
                <td>In Progress</td>
                <td>2025-10-10</td>
            </tr>
        </table>
        <button class="btn">Add Task</button>
    </div>
    <footer>© 2025 WORK NEST. All rights reserved.</footer>
</body>
</html>
