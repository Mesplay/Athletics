<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Athletics Event Registration</title>

    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-5">
        <div class="card shadow-sm">
            <div class="card-body">
                <h1 class="card-title mb-4">Athletics Event Registration</h1>

                <p class="text-danger">${errorMessage}</p>

                <form action="RegisterServlet" method="post">
                    <div class="mb-3">
                        <label class="form-label">Participant Name:</label>
                        <input type="text" class="form-control" name="participantName" value="${participantName}">
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Event Name:</label>
                        <select class="form-select" name="eventName">
                            <option value="">Select an event</option>
                            <option value="100m Dash" ${eventName == '100m Dash' ? 'selected' : ''}>100m Dash</option>
                            <option value="200m Dash" ${eventName == '200m Dash' ? 'selected' : ''}>200m Dash</option>
                            <option value="Long Jump" ${eventName == 'Long Jump' ? 'selected' : ''}>Long Jump</option>
                            <option value="Shot Put" ${eventName == 'Shot Put' ? 'selected' : ''}>Shot Put</option>
                        </select>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Age Group:</label>
                        <select class="form-select" name="ageGroup">
                            <option value="">Select an age group</option>
                            <option value="Youth" ${ageGroup == 'Youth' ? 'selected' : ''}>Youth</option>
                            <option value="Teen" ${ageGroup == 'Teen' ? 'selected' : ''}>Teen</option>
                            <option value="Adult" ${ageGroup == 'Adult' ? 'selected' : ''}>Adult</option>
                            <option value="Senior" ${ageGroup == 'Senior' ? 'selected' : ''}>Senior</option>
                        </select>
                    </div>

                    <input type="submit" class="btn btn-primary" value="Submit Registration">
                </form>
            </div>
        </div>
    </div>
</body>
</html>