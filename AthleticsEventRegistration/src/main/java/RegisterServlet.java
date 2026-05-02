import java.io.IOException;
import java.util.ArrayList;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/*
This servlet handles the registration submission, it validates form input, stores
the current registation in session, adds the users registration in a session based list,
shows the user the results page.
*/
@WebServlet(urlPatterns = {"/RegisterServlet"})
public class RegisterServlet extends HttpServlet {

    /*
    processes the registration form after the user submits it.
    @param request the HTTP request containing the form data
    @param response the HTTP response sent back to the browser
    @throws ServletException if the servlet has a processing error
    @throws IOException if there is an input/output error
    */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // gets form values from request
        String participantName = request.getParameter("participantName");
        String eventName = request.getParameter("eventName");
        String ageGroup = request.getParameter("ageGroup");

        // trim extra space from form value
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

        // validates form values before processing the registration
        if (participantName == null || participantName.isEmpty()
                || eventName == null || eventName.isEmpty()
                || ageGroup == null || ageGroup.isEmpty()) {
            errorMessage = "All fields are required.";
            
            // send error messages and values back to the form page
            request.setAttribute("errorMessage", errorMessage);
            request.setAttribute("participantName", participantName);
            request.setAttribute("eventName", eventName);
            request.setAttribute("ageGroup", ageGroup);

            request.getRequestDispatcher("index.jsp").forward(request, response);
            return;
        }
        
        // gets user current session
        HttpSession session = request.getSession();

        // stores current registration values in the session
        session.setAttribute("lastParticipantName", participantName);
        session.setAttribute("lastEventName", eventName);
        session.setAttribute("lastAgeGroup", ageGroup);

        // get current list of registration from session
        ArrayList<String[]> registrations =
                (ArrayList<String[]>) session.getAttribute("registrations");

        // if this is the first registation make a new list
        if (registrations == null) {
            registrations = new ArrayList<>();
        }
        
        // add new registration to the session list
        String[] registration = {participantName, eventName, ageGroup};
        registrations.add(registration);

        session.setAttribute("registrations", registrations);

        // send the current registration values to the result page
        request.setAttribute("participantName", participantName);
        request.setAttribute("eventName", eventName);
        request.setAttribute("ageGroup", ageGroup);

        request.getRequestDispatcher("result.jsp").forward(request, response);
    }
}