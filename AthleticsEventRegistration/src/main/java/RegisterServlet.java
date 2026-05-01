import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(urlPatterns = {"/RegisterServlet"})
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String participantName = request.getParameter("participantName");
        String eventName = request.getParameter("eventName");
        String ageGroup = request.getParameter("ageGroup");

        if (participantName != null) {
            participantName = participantName.trim();
        }

        if (eventName != null) {
            eventName = eventName.trim();
        }

        if (ageGroup != null) {
            ageGroup = ageGroup.trim();
        }

        String errorMessage = "";

        if (participantName == null || participantName.isEmpty()
                || eventName == null || eventName.isEmpty()
                || ageGroup == null || ageGroup.isEmpty()) {
            errorMessage = "All fields are required.";

            request.setAttribute("errorMessage", errorMessage);
            request.setAttribute("participantName", participantName);
            request.setAttribute("eventName", eventName);
            request.setAttribute("ageGroup", ageGroup);

            request.getRequestDispatcher("index.jsp").forward(request, response);
            return;
        }

        HttpSession session = request.getSession();

        session.setAttribute("lastParticipantName", participantName);
        session.setAttribute("lastEventName", eventName);
        session.setAttribute("lastAgeGroup", ageGroup);

        request.setAttribute("participantName", participantName);
        request.setAttribute("eventName", eventName);
        request.setAttribute("ageGroup", ageGroup);

        request.getRequestDispatcher("result.jsp").forward(request, response);
    }
}