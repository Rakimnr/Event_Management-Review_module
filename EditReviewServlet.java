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

@WebServlet("/edit-review")
public class EditReviewServlet extends HttpServlet {
    
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            int rid = Integer.parseInt(request.getParameter("id"));
            
            // Get existing review
            review existingReview = new reviewService().getReviewById(rid);
            
            // Get all events for dropdown
            List<Event> allEvents = new eventService().getAllEvents();
            
            request.setAttribute("review", existingReview);
            request.setAttribute("eventsList", allEvents);
            request.getRequestDispatcher("editReview.jsp").forward(request, response);
            
        } catch (Exception e) {
            response.sendRedirect("reviewSuccess.jsp?error=review_not_found");
        }
    }
}