<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Result</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #dbeafe, #e0f2fe);
            margin: 0;
            padding: 0;
        }
        .container {
            max-width: 700px;
            margin: 50px auto;
            background: #fff;
            padding: 25px 40px;
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.15);
        }
        h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #2563eb;
        }
        table {
            width: 100%;
            border-collapse: collapse;
        }
        table tr {
            border-bottom: 1px solid #e5e7eb;
        }
        table td {
            padding: 12px 8px;
        }
        table td:first-child {
            font-weight: bold;
            color: #374151;
            width: 30%;
        }
        table td:last-child {
            color: #1f2937;
        }
        .footer {
            text-align: center;
            margin-top: 20px;
            font-size: 14px;
            color: #6b7280;
        }
    </style>
</head>
<body>
<div class="container">
    <h2>Student Information</h2>
    <table>
        <tr>
            <td>First Name:</td>
            <td>${student.firstName}</td>
        </tr>
        <tr>
            <td>Last Name:</td>
            <td>${student.lastName}</td>
        </tr>
        <tr>
            <td>Email:</td>
            <td>${student.email}</td>
        </tr>
        <tr>
            <td>Mobile:</td>
            <td>${student.mobileNumber}</td>
        </tr>
        <tr>
            <td>Gender:</td>
            <td>${student.gender}</td>
        </tr>
        <tr>
            <td>Address:</td>
            <td>${student.address}</td>
        </tr>
        <tr>
            <td>City:</td>
            <td>${student.city}</td>
        </tr>
        <tr>
            <td>Pin Code:</td>
            <td>${student.pinCode}</td>
        </tr>
        <tr>
            <td>State:</td>
            <td>${student.state}</td>
        </tr>
        <tr>
            <td>Country:</td>
            <td>${student.country}</td>
        </tr>
        <tr>
            <td>Hobbies:</td>
            <td>${student.hobbies}</td>
        </tr>
        <tr>
            <td>Birthday:</td>
            <td>${student.birthdate}</td>
        </tr>
    </table>
    <div class="footer">
        &copy; 2025 Student Registration System
    </div>
</div>
</body>
</html>
