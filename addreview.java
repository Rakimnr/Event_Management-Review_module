package servlet;

import java.io.IOException;
import java.util.List;
import java.sql.SQLException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.review;
import model.Event;
import services.reviewService;
import services.eventService;

@WebServlet("/addreview")
public class addreview extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            // 1. Get and validate parameters
            String name = request.getParameter("name").trim();
            String email = request.getParameter("email").trim();
            String location = request.getParameter("location").trim();
            int eid = Integer.parseInt(request.getParameter("eid"));
            String description = request.getParameter("description").trim();

            // 2. Basic validation
            if(name.isEmpty() || email.isEmpty() || location.isEmpty() || description.isEmpty()) {
                response.sendRedirect("reviewform.jsp?error=empty_fields");
                return;
            }

            // 3. Validate email format
            if(!email.matches("^[\\w-\\.]+@([\\w-]+\\.)+[\\w-]{2,4}$")) {
                response.sendRedirect("reviewform.jsp?error=invalid_email");
                return;
            }

            // 4. Check for existing review with same email and event
            reviewService rService = new reviewService();
            review existingReview = rService.getReviewByEmailAndEvent(email, eid);
            
            if(existingReview != null) {
                // Redirect to edit page if review already exists
                response.sendRedirect("edit-review?id=" + existingReview.getRid());
                return;
            }

            // 5. Create review object
            review newReview = new review();
            newReview.setName(name);
            newReview.setEmail(email);
            newReview.setLocation(location);
            newReview.setEid(eid);
            newReview.setDescription(description);

            // 6. Save to database
            int rid = rService.registerReview(newReview);
            newReview.setRid(rid);

            // 7. Get event details using existing service
            List<Event> allEvents = new eventService().getAllEvents();
            Event targetEvent = null;
            
            // Find matching event
            for(Event event : allEvents) {
                if(event.getEid() == eid) {
                    targetEvent = event;
                    break;
                }
            }

            // 8. Set attributes for success page
            request.setAttribute("review", newReview);
            request.setAttribute("event", targetEvent);

            // 9. Forward to success page
            RequestDispatcher rd = request.getRequestDispatcher("reviewSuccess.jsp");
            rd.forward(request, response);

        } catch (NumberFormatException e) {
            response.sendRedirect("reviewform.jsp?error=invalid_id");
        } catch (SQLException e) {
            response.sendRedirect("reviewform.jsp?error=db_error&code=" + e.getErrorCode());
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("reviewform.jsp?error=server_error");
        }
    }
}
