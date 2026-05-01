<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Athletics Event Registration</title>
</head>
<body>
    <h1>Athletics Event Registration</h1>

    <p style="color:red;">${errorMessage}</p>

    <form action="RegisterServlet" method="post">
        <label>Participant Name:</label>
        <input type="text" name="participantName" value="${participantName}"><br><br>

        <label>Event Name:</label>
        <input type="text" name="eventName" value="${eventName}"><br><br>

        <label>Age Group:</label>
        <input type="text" name="ageGroup" value="${ageGroup}"><br><br>

        <input type="submit" value="Submit Registration">
    </form>
</body>
</html>