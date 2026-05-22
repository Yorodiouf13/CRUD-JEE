package dao;

import Beans.User;
import java.sql.*;
import java.util.ArrayList;

public class UtilisateurDao  {

	private static final String URL      = "jdbc:mysql://localhost:3306/basebi";
    private static final String USER     = "root";
    private static final String PASSWORD = "";

	            //LA CONNEXION
		        private Connection getConnection() throws SQLException {
			        return DriverManager.getConnection(URL, USER, PASSWORD);
			    }
			
		        
		        
		        //CHARGEMENT DU DRIVER
		        static {
		            try {
		                Class.forName("com.mysql.cj.jdbc.Driver");
		            } catch (ClassNotFoundException e) {
		                e.printStackTrace();
		            }
		        }
		        
			    
		      //Ajouter un utilisateur
		        public boolean Ajouter(User user) {
		            String sql = "INSERT INTO users (nom, prenom) VALUES (?, ?)";
		            try (
		            	 Connection conn = getConnection();
		                 PreparedStatement ps = conn.prepareStatement(sql)) {
		            	
		            	ps.setString(1, user.getNom());
		            	ps.setString(2, user.getPrenom()); 
		                ps.executeUpdate();
		                return true;
		            } catch (SQLException e) {
		                e.printStackTrace();
		                return false;
		            }
		        }
		        
		        
		        //Supprimer un utilisateur
		        public boolean Supprimer(User user) {
		        	String sql = "DELETE FROM users WHERE nom = ? AND prenom = ?";
		        	
		        	
		        	 try (
		        			Connection conn = getConnection();
			                PreparedStatement ps = conn.prepareStatement(sql)) {
			            	
			            	ps.setString(1, user.getNom());
			            	ps.setString(2, user.getPrenom());
			            	
			                ps.executeUpdate();
			                return true;
			            }catch (SQLException e) {
			                e.printStackTrace();
			                return false;
			            } 
		        }
		        
		        
		        
		        //Modifier PRENOM d'un utilisateur en passant le nouveau prenom et l'id
		        public boolean Modifier(int id,String Nnom) {
		        	String sql = "UPDATE users set nom = ?  WHERE id = ?";
		        	
		        	
		        	 try (
		        			Connection conn = getConnection();
			                PreparedStatement ps = conn.prepareStatement(sql)) {
			            	
			            	ps.setString(1, Nnom);
			            	ps.setInt(2, id);
			            	
			                ps.executeUpdate();
			                return true;
			            }catch (SQLException e) {
			                e.printStackTrace();
			                return false;
			            } 
		        }
		        
		        
		        //RETOURNER TOUT LE CONTENU DE LA TABLE USERS
		        public ArrayList<User> Lister() {
		        	String sql = "SELECT *FROM users";
		        	ArrayList<User> liste = new ArrayList<>();
		        	
		        	 try (
		        			 Connection conn = getConnection();
		        			 Statement st = conn.createStatement();
		        	         ResultSet rs = st.executeQuery(sql)) {
		        		     while (rs.next()) {
		        	            User u = new User(
		        	                rs.getInt("id"),
		        	                rs.getString("nom"),
		        	                rs.getString("prenom")
		        	            );
		        	          liste.add(u);
		        		     }
			            	
			            }catch (SQLException e) {
			                e.printStackTrace();
			               
			            } 
		          return liste;
		        }
	
	
	
	
	
	
	
	
}





