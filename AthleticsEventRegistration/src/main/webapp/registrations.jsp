<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Session Registrations</title>

    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-5">
        <h1 class="mb-4">Session Registration List</h1>

        <%
            ArrayList<String[]> registrations =
                    (ArrayList<String[]>) session.getAttribute("registrations");

            String[] events = {"100m Dash", "200m Dash", "Long Jump", "Shot Put"};
        %>

        <% if (registrations == null || registrations.isEmpty()) { %>
            <div class="alert alert-info">
                No registrations have been submitted during this session yet.
            </div>
        <% } else { %>

            <% for (String event : events) { %>
                <div class="card shadow-sm mb-4">
                    <div class="card-body">
                        <h2 class="card-title"><%= event %></h2>

                        <table class="table table-striped table-bordered mt-3">
                            <thead>
                                <tr>
                                    <th>Participant Name</th>
                                    <th>Age Group</th>
                                </tr>
                            </thead>
                            <tbody>
                                <%
                                    boolean found = false;

                                    for (String[] registration : registrations) {
                                        String participantName = registration[0];
                                        String eventName = registration[1];
                                        String ageGroup = registration[2];

                                        if (eventName.equals(event)) {
                                            found = true;
                                %>
                                            <tr>
                                                <td><%= participantName %></td>
                                                <td><%= ageGroup %></td>
                                            </tr>
                                <%
                                        }
                                    }

                                    if (!found) {
                                %>
                                        <tr>
                                            <td colspan="2">No registrations for this event yet.</td>
                                        </tr>
                                <%
                                    }
                                %>
                            </tbody>
                        </table>
                    </div>
                </div>
            <% } %>

        <% } %>

        <a href="index.jsp" class="btn btn-secondary">Back to Registration Form</a>
    </div>
</body>
</html>