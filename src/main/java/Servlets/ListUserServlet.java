package Servlets;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import Beans.User;
import dao.UtilisateurDao;

@WebServlet("/ListUserServlet")
public class ListUserServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UtilisateurDao dao;
    
    public void init() throws ServletException {
        dao = new UtilisateurDao();
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ArrayList<User> listeUser = dao.Lister();
        
        // On envoie la liste à la nouvelle JSP 'list.jsp'
        request.setAttribute("listeUsers", listeUser);
        request.getRequestDispatcher("WEB-INF/jsp/list.jsp").forward(request, response);
    }
}