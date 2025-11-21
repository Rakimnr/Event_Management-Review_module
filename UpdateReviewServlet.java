package servlet;

import java.io.IOException;
import java.util.List;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import model.review;
import model.Event;
import services.reviewService;
import services.eventService;

@WebServlet("/update-review")
public class UpdateReviewServlet extends HttpServlet {
    
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            // Get parameters
            int rid = Integer.parseInt(request.getParameter("rid"));
            String email = request.getParameter("email").trim();
            String name = request.getParameter("name").trim();
            String location = request.getParameter("location").trim();
            int eid = Integer.parseInt(request.getParameter("eid"));
            String description = request.getParameter("description").trim();

            // Validate inputs
            if(name.isEmpty() || location.isEmpty() || description.isEmpty()) {
                response.sendRedirect("edit-review?id=" + rid + "&error=empty_fields");
                return;
            }

            // Update review object
            review updatedReview = new review();
            updatedReview.setRid(rid);
            updatedReview.setEmail(email);
            updatedReview.setName(name);
            updatedReview.setLocation(location);
            updatedReview.setEid(eid);
            updatedReview.setDescription(description);

            // Save to database
            boolean success = new reviewService().updateReview(updatedReview);

            if(success) {
                // Retrieve updated review and event details
                review finalReview = new reviewService().getReviewById(rid);
                List<Event> allEvents = new eventService().getAllEvents();
                Event targetEvent = null;
                
                for(Event event : allEvents) {
                    if(event.getEid() == finalReview.getEid()) {
                        targetEvent = event;
                        break;
                    }
                }

                // Set attributes for success page
                request.setAttribute("review", finalReview);
                request.setAttribute("event", targetEvent);
                request.setAttribute("update", "success");

                // Forward to success page
                RequestDispatcher rd = request.getRequestDispatcher("reviewSuccess.jsp");
                rd.forward(request, response);
            } else {
                response.sendRedirect("edit-review?id=" + rid + "&error=update_failed");
            }

        } catch (NumberFormatException e) {
            response.sendRedirect("edit-review?error=invalid_id");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("edit-review?error=server_error");
        }
    }
}
