<%@ page import="java.util.List, model.Event" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Submit a Review</title>
    <!-- Link Bootstrap CSS -->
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
            margin-bottom: 20px;
        }
        .form-header h1 {
            font-size: 2rem;
            font-weight: bold;
            color: #6a11cb;
        }
        .btn-submit {
            background-color: #6a11cb;
            color: white;
            font-weight: bold;
            border: none;
            padding: 10px 20px;
            font-size: 1.2rem;
            border-radius: 5px;
            transition: background-color 0.3s ease;
        }
        .btn-submit:hover {
            background-color: #2575fc;
        }
        .form-label {
            font-weight: bold;
            color: #6c757d;
        }
        .form-control:focus { 
            border-color: #6a11cb; 
            box-shadow: 0 0 0 0.2rem rgba(106,17,203,0.25);
        }
        .alert-danger {
            background: #f8d7da;
            border-color: #f5c6cb;
            color: #721c24;
            padding: 15px;
            border-radius: 8px;
        }
    </style>
</head>
<body>

<div class="container">
    <div class="form-container">
        <div class="form-header">
            <h1>Submit a Review</h1>
        </div>
        
        <!-- Error Messages -->
        <% if(request.getParameter("error") != null) { %>
            <div class="alert alert-danger text-center mb-4">
                <%
                    String error = request.getParameter("error");
                    if ("empty_fields".equals(error)) {
                        out.print("Please fill all required fields!");
                    } else if ("invalid_id".equals(error)) {
                        out.print("Invalid event selection!");
                    } else if ("db_error".equals(error)) {
                        out.print("Database error: " + request.getParameter("code"));
                    } else {
                        out.print("An error occurred. Please try again.");
                    }
                %>
            </div>
        <% } %>

        <form action="addreview" method="post">
            <!-- Name Input -->
            <div class="mb-3">
                <label for="name" class="form-label">Your Name</label>
                <input type="text" id="name" name="name" class="form-control" 
                       placeholder="Enter your name" required>
            </div>
            
            <!-- Email Input -->
            <div class="mb-3">
    			<label for="email" class="form-label">Your Email</label>
    			<input type="email" id="email" name="email" class="form-control" 
           				placeholder="Enter your email" required>
			</div>
            
            <!-- Location Input -->
            <div class="mb-3">
                <label for="location" class="form-label">Your Location</label>
                <input type="text" id="location" name="location" class="form-control" 
                       placeholder="Enter your location (e.g., New York, USA)" required>
            </div>
            
            <!-- Event Selection Dropdown -->
            <div class="mb-3">
                <label for="eid" class="form-label">Select Event</label>
                <select id="eid" name="eid" class="form-control" required>
                    <option value="">Choose an event...</option>
                    <% 
                        List<Event> events = (List<Event>) request.getAttribute("eventsList");
                        if(events != null) {
                            for(Event event : events) { 
                    %>
                        <option value="<%= event.getEid() %>">
                            <%= event.getTitle() %> - <%= event.getDate() %>
                        </option>
                    <% 
                            }
                        } 
                    %>
                </select>
            </div>
            
            <!-- Review Textarea -->
            <div class="mb-3">
                <label for="description" class="form-label">Your Review</label>
                <textarea id="description" name="description" class="form-control" rows="5" required></textarea>
            </div>
            
            <!-- Submit Button -->
            <div class="text-center">
                <button type="submit" class="btn btn-submit">Submit Review</button>
            </div>
        </form>
    </div>
</div>

<!-- Link Bootstrap JS -->
<script src="js/bootstrap.bundle.min.js"></script>
</body>
</html>