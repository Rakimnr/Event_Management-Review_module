<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List, model.Event" %>
<html>
<head>
    <title>Edit Review</title>
    <link rel="stylesheet" href="CSS/bootstrap.min.css">
    <style>
        body {
            font-family: 'Arial', sans-serif;
            background-color: #f8f9fa;
        }
        .form-container {
            margin: 50px auto;
            max-width: 600px;
            background-color: white;
            border-radius: 15px;
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
            padding: 30px;
        }
        .form-header {
            text-align: center;
            margin-bottom: 30px;
        }
        .form-header h1 {
            font-size: 2rem;
            font-weight: bold;
            color: #6a11cb;
        }
        .form-label {
            font-weight: bold;
            color: #495057;
        }
        .btn-update {
            background-color: #6a11cb;
            color: white;
            font-weight: bold;
            border: none;
            padding: 10px 25px;
            font-size: 1.1rem;
            border-radius: 5px;
            transition: all 0.3s ease;
        }
        .btn-update:hover {
            background-color: #2575fc;
            transform: translateY(-2px);
        }
        .alert-danger {
            background-color: #f8d7da;
            border-color: #f5c6cb;
            color: #721c24;
            border-radius: 8px;
        }
        .form-control:focus {
            border-color: #6a11cb;
            box-shadow: 0 0 0 0.25rem rgba(106, 17, 203, 0.25);
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="form-container">
            <div class="form-header">
                <h1>Edit Your Review</h1>
            </div>
            
            <%-- Error Message Display --%>
            <% if(request.getParameter("error") != null) { %>
                <div class="alert alert-danger text-center mb-4">
                    <%
                    String error = request.getParameter("error");
                    if ("empty_fields".equals(error)) {
                        out.print("Please fill all required fields!");
                    } else if ("invalid_email".equals(error)) {
                        out.print("Please enter a valid email address!");
                    } else {
                        out.print("Failed to update review. Please try again.");
                    }
                    %>
                </div>
            <% } %>
            
            <form action="update-review" method="post">
                <input type="hidden" name="rid" value="${review.rid}">
                
                <%-- Email Field  --%>
                <div class="mb-4">
                    <label for="email" class="form-label">Email Address</label>
                    <input type="email" id="email" name="email" 
                           value="${review.email}" class="form-control" 
                           readonly required>
                </div>
                
                <%-- Name Field --%>
                <div class="mb-4">
                    <label for="name" class="form-label">Your Name</label>
                    <input type="text" id="name" name="name" 
                           value="${review.name}" class="form-control" 
                           placeholder="Enter your name" required>
                </div>
                
                <%-- Location Field --%>
                <div class="mb-4">
                    <label for="location" class="form-label">Your Location</label>
                    <input type="text" id="location" name="location" 
                           value="${review.location}" class="form-control" 
                           placeholder="Enter your location" required>
                </div>
                
                <%-- Event Selection --%>
                <div class="mb-4">
                    <label for="eid" class="form-label">Event</label>
                    <select id="eid" name="eid" class="form-select" required>
                        <option value="">Select an event...</option>
                        <% 
                            List<Event> events = (List<Event>) request.getAttribute("eventsList");
                            if(events != null) {
                                for(Event event : events) { 
                        %>
                            <option value="<%= event.getEid() %>" 
                                ${event.getEid() == review.eid ? 'selected' : ''}>
                                <%= event.getTitle() %> - <%= event.getDate() %>
                            </option>
                        <% 
                                }
                            } 
                        %>
                    </select>
                </div>
                
                <%-- Review Text --%>
                <div class="mb-4">
                    <label for="description" class="form-label">Your Review</label>
                    <textarea id="description" name="description" class="form-control" 
                              rows="5" placeholder="Share your experience..." 
                              required>${review.description}</textarea>
                </div>
                
                <%-- Submit Button --%>
                <div class="text-center mt-4">
                    <button type="submit" class="btn btn-update">
                        <i class="bi bi-save-fill"></i> Save Changes
                    </button>
                </div>
            </form>
        </div>
    </div>

    <%-- Bootstrap Icons --%>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.8.0/font/bootstrap-icons.css">
    <%-- Bootstrap JS --%>
    <script src="js/bootstrap.bundle.min.js"></script>
</body>
</html>