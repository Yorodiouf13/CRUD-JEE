package Servlets;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import Beans.User;
import dao.UtilisateurDao;

@WebServlet("/UpdateUserServlet")
public class UpdateUserServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UtilisateurDao dao;
    
    public void init() throws ServletException {
        dao = new UtilisateurDao();
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("WEB-INF/jsp/update.jsp").forward(request, response);
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String i = request.getParameter("id");
        String Nnom = request.getParameter("Nnom");
        int id = Integer.parseInt(i);
        
        User u = new User();
        u.setId(id);
        u.setNom(Nnom);
        
        if(dao.Modifier(id, Nnom)) {
            request.setAttribute("success", "Enregistrement réussi ! Le nouveau nom est : " + u.getNom());
        }
        
        request.getRequestDispatcher("WEB-INF/jsp/update.jsp").forward(request, response);
    }
}