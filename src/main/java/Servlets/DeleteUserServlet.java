package Servlets;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import Beans.User;
import dao.UtilisateurDao;

@WebServlet("/DeleteUserServlet")
public class DeleteUserServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UtilisateurDao dao;
    
    public void init() throws ServletException {
        dao = new UtilisateurDao();
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("WEB-INF/jsp/delete.jsp").forward(request, response);
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String nom = request.getParameter("nom");
        String prenom = request.getParameter("prenom");
        
        User u = new User();
        u.setNom(nom);
        u.setPrenom(prenom);
        
        if(dao.Supprimer(u)) {
            request.setAttribute("success", "L'utilisateur " + u.getPrenom() + " " + u.getNom() + " a été supprimé avec succès.");
        }
        
        request.getRequestDispatcher("WEB-INF/jsp/delete.jsp").forward(request, response);
    }
}