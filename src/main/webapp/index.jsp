<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Student Registration Form</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #b3e6ff;
            margin: 0;
            padding: 0;
        }
        .container {
            width: 80%;
            margin: 30px auto;
            background: #f8ffff;
            padding: 20px 40px;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.2);
        }
        h2 {
            text-align: center;
            color: #006699;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
        }
        table, th, td {
            border: 1px solid #ccc;
        }
        th, td {
            padding: 8px;
            text-align: center;
        }
        label {
            display: inline-block;
            width: 150px;
            font-weight: bold;
            margin-bottom: 8px;
        }
        input[type=text], input[type=email], input[type=number], textarea, select {
            width: 250px;
            padding: 6px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }
        textarea {
            width: 300px;
            height: 70px;
        }
        .row {
            margin: 10px 0;
        }
        .actions {
            text-align: center;
            margin-top: 20px;
        }
        .btn {
            background: #006699;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            margin: 0 10px;
        }
        .btn:hover {
            background: #004466;
        }
    </style>
</head>
<body>
<div class="container">
    <h2>Student Registration Form</h2>
    <form action="registration-form" method="POST">

        <div class="row">
            <label>First name:</label>
            <input type="text" name="txtFirstName" maxlength="30" required>
        </div>

        <div class="row">
            <label>Last name:</label>
            <input type="text" name="txtLastName" maxlength="30" required>
        </div>

        <div class="row">
            <label>Date of birth:</label>
            <select name="day">
                <option>Day</option>
                <% for(int i=1;i<=31;i++){ %>
                <option><%= i %></option>
                <% } %>
            </select>
            <select name="month">
                <option>Month</option>
                <option>Jan</option><option>Feb</option><option>Mar</option>
                <option>Apr</option><option>May</option><option>Jun</option>
                <option>Jul</option><option>Aug</option><option>Sep</option>
                <option>Oct</option><option>Nov</option><option>Dec</option>
            </select>
            <select name="year">
                <option>Year</option>
                <% for(int y=1980;y<=2024;y++){ %>
                <option><%= y %></option>
                <% } %>
            </select>
        </div>

        <div class="row">
            <label>Email:</label>
            <input type="email" name="email" required>
        </div>

        <div class="row">
            <label>Mobile number:</label>
            <input type="text" name="txtMobileNumber" maxlength="10" required>
        </div>

        <div class="row">
            <label>Gender:</label>
            <input type="radio" name="gender" value="Male"> Male
            <input type="radio" name="gender" value="Female"> Female
        </div>

        <div class="row">
            <label>Address:</label>
            <textarea name="textareaAddress"></textarea>
        </div>

        <div class="row">
            <label>City:</label>
            <input type="text" name="txtCity" maxlength="30">
        </div>

        <div class="row">
            <label>Pin code:</label>
            <input type="text" name="txtPinCode" maxlength="6">
        </div>

        <div class="row">
            <label>State:</label>
            <input type="text" name="txtState" maxlength="30">
        </div>

        <div class="row">
            <label>Country:</label>
            <select name="country">
                <option>India</option>
                <option>Vietnam</option>
                <option>USA</option>
                <option>UK</option>
            </select>
        </div>

        <div class="row">
            <label>Hobbies:</label>
            <input type="checkbox" name="hobbies" value="Drawing"> Drawing
            <input type="checkbox" name="hobbies" value="Singing"> Singing
            <input type="checkbox" name="hobbies" value="Dancing"> Dancing
            <input type="checkbox" name="hobbies" value="Sketching"> Sketching
            <input type="checkbox" name="hobbies" value="Others"> Others
        </div>

        <h3>Qualification</h3>
        <table>
            <tr>
                <th>Sl.No.</th>
                <th>Examination</th>
                <th>Board</th>
                <th>Percentage</th>
                <th>Year of Passing</th>
            </tr>
            <tr>
                <td>1</td><td>Class X</td>
                <td><input type="text" name="board1"></td>
                <td><input type="text" name="percent1"></td>
                <td><input type="text" name="year1"></td>
            </tr>
            <tr>
                <td>2</td><td>Class XII</td>
                <td><input type="text" name="board2"></td>
                <td><input type="text" name="percent2"></td>
                <td><input type="text" name="year2"></td>
            </tr>
            <tr>
                <td>3</td><td>Graduation</td>
                <td><input type="text" name="board3"></td>
                <td><input type="text" name="percent3"></td>
                <td><input type="text" name="year3"></td>
            </tr>
            <tr>
                <td>4</td><td>Masters</td>
                <td><input type="text" name="board4"></td>
                <td><input type="text" name="percent4"></td>
                <td><input type="text" name="year4"></td>
            </tr>
        </table>

        <div class="row">
            <label>Course applies for:</label>
            <input type="radio" name="course" value="BCA"> BCA
            <input type="radio" name="course" value="B.Com"> B.Com
            <input type="radio" name="course" value="B.Sc"> B.Sc
        </div>

        <div class="actions">
            <input type="submit" class="btn" value="Submit">
            <input type="reset" class="btn" value="Reset">
        </div>
    </form>
</div>
</body>
</html>
