package Servlets;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import Beans.User;
import dao.UtilisateurDao;

@WebServlet("/AddUserServlet")
public class AddUserServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UtilisateurDao dao;
    
    public void init() throws ServletException {
        dao = new UtilisateurDao();
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("WEB-INF/jsp/adduser.jsp").forward(request, response);
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String prenom = request.getParameter("prenom");
        String nom = request.getParameter("nom");
        
        User u = new User();
        u.setNom(nom);
        u.setPrenom(prenom);
        
        if(dao.Ajouter(u)) {
            request.setAttribute("success", "L'utilisateur " + u.getPrenom() + " " + u.getNom() + " a bien été inscrit !");
        } else {
            request.setAttribute("error", "Erreur lors de l'inscription !");
        }
        
        // On réaffiche la page avec le message d'état intégré proprement
        request.getRequestDispatcher("WEB-INF/jsp/adduser.jsp").forward(request, response);
    }
}