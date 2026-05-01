<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Registration Result</title>
</head>
<body>
    <h1>Registration Received</h1>

    <p><strong>Participant Name:</strong> ${participantName}</p>
    <p><strong>Event Name:</strong> ${eventName}</p>
    <p><strong>Age Group:</strong> ${ageGroup}</p>

    <h2>Last Registration Saved in Session</h2>

    <p><strong>Last Participant Name:</strong> ${sessionScope.lastParticipantName}</p>
    <p><strong>Last Event Name:</strong> ${sessionScope.lastEventName}</p>
    <p><strong>Last Age Group:</strong> ${sessionScope.lastAgeGroup}</p>

    <a href="index.jsp">Go Back</a>
</body>
</html>