package services;

import model.review;
import controller.DBConnector;
import java.sql.*;

public class reviewService {
    
    // Registration method with email
    public int registerReview(review rev) throws SQLException, ClassNotFoundException {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet generatedKeys = null;
        
        try {
            conn = DBConnector.getConnection();
            conn.setAutoCommit(false);  // Start transaction
            
            String sql = "INSERT INTO review (name, email, location, eid, description) " +
                         "VALUES (?, ?, ?, ?, ?)";
            pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            
            // Set parameters
            pstmt.setString(1, rev.getName());
            pstmt.setString(2, rev.getEmail());
            pstmt.setString(3, rev.getLocation());
            pstmt.setInt(4, rev.getEid());
            pstmt.setString(5, rev.getDescription());
            
            int affectedRows = pstmt.executeUpdate();
            int generatedId = -1;
            
            if (affectedRows > 0) {
                generatedKeys = pstmt.getGeneratedKeys();
                if (generatedKeys.next()) {
                    generatedId = generatedKeys.getInt(1);
                }
            }
            
            conn.commit();  // Commit transaction
            return generatedId;

        } catch (SQLException e) {
            if (conn != null) conn.rollback();
            throw e;
        } finally {
            closeResources(generatedKeys, pstmt, conn);
        }
    }

    // Update method with transaction and proper parameters
    public boolean updateReview(review rev) throws SQLException, ClassNotFoundException {
        Connection conn = null;
        PreparedStatement pstmt = null;
        
        try {
            conn = DBConnector.getConnection();
            conn.setAutoCommit(false);  // Start transaction
            
            String sql = "UPDATE review SET " +
                         "name = ?, " +
                         "location = ?, " +
                         "eid = ?, " +
                         "description = ? " +
                         "WHERE rid = ? AND email = ?";
            
            pstmt = conn.prepareStatement(sql);
            
            // Set parameters in EXACT SQL order
            pstmt.setString(1, rev.getName());
            pstmt.setString(2, rev.getLocation());
            pstmt.setInt(3, rev.getEid());
            pstmt.setString(4, rev.getDescription());
            pstmt.setInt(5, rev.getRid());
            pstmt.setString(6, rev.getEmail());
            
            int affected = pstmt.executeUpdate();
            conn.commit();  // Commit transaction
            return affected > 0;

        } catch (SQLException e) {
            if (conn != null) conn.rollback();
            throw e;
        } finally {
            closeResources(null, pstmt, conn);
        }
    }

    // Get review by email and event
    public review getReviewByEmailAndEvent(String email, int eid) throws SQLException, ClassNotFoundException {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        
        try {
            conn = DBConnector.getConnection();
            String sql = "SELECT * FROM review WHERE email = ? AND eid = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, email);
            pstmt.setInt(2, eid);
            
            rs = pstmt.executeQuery();
            if (rs.next()) {
                return extractReviewFromResultSet(rs);
            }
            return null;

        } finally {
            closeResources(rs, pstmt, conn);
        }
    }

    // Get review by ID
    public review getReviewById(int rid) throws SQLException, ClassNotFoundException {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        
        try {
            conn = DBConnector.getConnection();
            String sql = "SELECT * FROM review WHERE rid = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, rid);
            
            rs = pstmt.executeQuery();
            if (rs.next()) {
                return extractReviewFromResultSet(rs);
            }
            return null;

        } finally {
            closeResources(rs, pstmt, conn);
        }
    }

    // Helper method to create review object from ResultSet
    private review extractReviewFromResultSet(ResultSet rs) throws SQLException {
        review rev = new review();
        rev.setRid(rs.getInt("rid"));
        rev.setName(rs.getString("name"));
        rev.setEmail(rs.getString("email"));
        rev.setLocation(rs.getString("location"));
        rev.setEid(rs.getInt("eid"));
        rev.setDescription(rs.getString("description"));
        return rev;
    }

    // Unified resource closing method
    private void closeResources(ResultSet rs, Statement stmt, Connection conn) {
        try {
            if (rs != null) rs.close();
            if (stmt != null) stmt.close();
            if (conn != null) conn.close();
        } catch (SQLException e) {
            System.err.println("Error closing resources: " + e.getMessage());
        }
    }

	public boolean deleteReview(int rid) throws SQLException, ClassNotFoundException {
		Connection conn = null;
		PreparedStatement pstmt = null;
    
		try {
			conn = DBConnector.getConnection();
			conn.setAutoCommit(false);
        
			String sql = "DELETE FROM review WHERE rid = ?";
			pstmt = conn.prepareStatement(sql);
			pstmt.setInt(1, rid);
        
			int affected = pstmt.executeUpdate();
			conn.commit();
			return affected > 0;
        
    } catch (SQLException e) {
        	if (conn != null) conn.rollback();
        	throw e;
    } 
		finally {
			closeResources(null, pstmt, conn);
    }
}
}