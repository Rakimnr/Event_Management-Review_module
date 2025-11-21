# Review System – Event Management OOP Project (Java + JSP)

## What is this?
This repository contains the **Review System** that I developed for our OOP **Event Management System**.
Users can give feedback for events, edit their feedback, or delete it.

This repo includes **only my part (Review Module)**, not the full project.

---

## Technologies Used
- Java (Servlets)
- JSP / HTML / CSS
- Apache Tomcat Server
- MySQL (SQL Workbench)
- Eclipse IDE

---

## Files Included
### JSP Pages (UI)
- `review.jsp` – Review main page
- `reviewform.jsp` – Form to submit a review
- `editReview.jsp` – Form to edit a review
- `reviewSuccess.jsp` – Success page after submit/update
- `editReview.jsp`

### Java Classes / Servlets
- `review.java` – Review model (rid, name, email, location, eid, description) :contentReference[oaicite:2]{index=2}
- `reviewService.java` – Handles database CRUD operations 
- `DBConnector.java` – Creates DB connection (edit credentials before running) :contentReference[oaicite:4]{index=4}
- `LoadEventsServlet.java` – Loads event list for dropdown :contentReference[oaicite:5]{index=5}
- `addreview.java` – Adds new review with validation + duplicates check :contentReference[oaicite:6]{index=6}
- `EditReviewServlet.java` – Loads existing review into edit page :contentReference[oaicite:7]{index=7}
- `UpdateReviewServlet.java` – Updates review data :contentReference[oaicite:8]{index=8}
- `DeleteReviewServlet.java` – Deletes review by id :contentReference[oaicite:9]{index=9}

---

## How the Review System Works (Step by Step)

### 1. Submit a Review
1. User opens `review.jsp`
2. Clicks **Submit Review**
3. `/load-events` servlet loads events list and opens `reviewform.jsp` :contentReference[oaicite:10]{index=10}
4. User fills form and submits
5. `/addreview` servlet:
   - checks empty fields
   - validates email format
   - prevents duplicates (same email + same event) 
   - saves review to DB :contentReference[oaicite:12]{index=12}
6. User sees `reviewSuccess.jsp`

### 2. Edit a Review
1. From success page, user clicks **Edit**
2. `/edit-review?id=RID` loads review data and event list :contentReference[oaicite:13]{index=13}
3. User updates details and submits
4. `/update-review` updates the review in DB 
5. User sees success page again

### 3. Delete a Review
1. User clicks **Delete**
2. `/DeleteReviewServlet?id=RID` deletes review from DB 
3. Redirects back to `review.jsp`

---

## Database Table
Create this table in MySQL:

```sql
CREATE TABLE review (
    rid INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL,
    location VARCHAR(120) NOT NULL,
    eid INT NOT NULL,
    description TEXT NOT NULL,
    UNIQUE (email, eid)
);
