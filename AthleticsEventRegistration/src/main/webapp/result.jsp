<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Registration Result</title>

    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-5">
        <div class="card shadow-sm mb-4">
            <div class="card-body">
                <h1 class="card-title mb-4">Registration Received</h1>

                <p><strong>Participant Name:</strong> ${participantName}</p>
                <p><strong>Event Name:</strong> ${eventName}</p>
                <p><strong>Age Group:</strong> ${ageGroup}</p>
            </div>
        </div>

        <div class="card shadow-sm mb-4">
            <div class="card-body">
                <h2 class="card-title mb-4">Current Registration Saved in Session</h2>

                <p><strong>Session Participant Name:</strong> ${sessionScope.lastParticipantName}</p>
                <p><strong>Session Event Name:</strong> ${sessionScope.lastEventName}</p>
                <p><strong>Session Age Group:</strong> ${sessionScope.lastAgeGroup}</p>
            </div>
        </div>

        <a href="index.jsp" class="btn btn-secondary">Go Back</a>
        <a href="registrations.jsp" class="btn btn-primary">View Registrations</a>
    </div>
</body>
</html>