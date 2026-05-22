<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="Beans.User" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registre Core</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body { background: #0f111a; min-height: 100vh; color: #ffffff; font-family: 'Segoe UI', system-ui, sans-serif; }
        .glass-nav { background: #161925; border-bottom: 2px solid #06b6d4; }
        .glass-card { background: #1a1f36; border: 1px solid rgba(255, 255, 255, 0.1); border-radius: 16px; }
        .text-cyan { color: #06b6d4 !important; }
        .text-purple { color: #c084fc !important; }
        .custom-table { color: #ffffff !important; }
        .custom-table th { background: #161925 !important; color: #c084fc !important; font-weight: bold; border-bottom: 2px solid #06b6d4 !important; }
        .custom-table td { background: transparent !important; color: #ffffff !important; border-bottom: 1px solid rgba(255, 255, 255, 0.1); padding: 15px 10px; }
        .badge-id { background: rgba(6, 182, 212, 0.2); color: #06b6d4; border: 1px solid #06b6d4; padding: 4px 10px; border-radius: 6px; font-weight: bold; }
    </style>
</head>
<body>

    <nav class="navbar navbar-expand-lg navbar-dark glass-nav mb-5 py-3">
        <div class="container">
            <a class="navbar-brand fw-bold text-cyan" href="#"><i class="bi bi-cpu-fill me-2"></i>GesUsers Core</a>
            <div class="navbar-nav ms-auto">
                <a class="nav-link text-white" href="AddUserServlet"><i class="bi bi-person-plus-fill me-1"></i> Nouveau</a>
                <a class="nav-link active text-info fw-bold" href="ListUserServlet"><i class="bi bi-grid-3x3-gap-fill me-1"></i> Base</a>
                <a class="nav-link text-white" href="UpdateUserServlet"><i class="bi bi-sliders me-1"></i> Éditer</a>
                <a class="nav-link text-white" href="DeleteUserServlet"><i class="bi bi-trash3-fill me-1"></i> Purger</a>
            </div>
        </div>
    </nav>

    <div class="container">
        <div class="card glass-card shadow-lg p-4">
            <div class="d-flex justify-content-between align-items-center mb-4 border-bottom border-secondary border-opacity-30 pb-3">
                <div>
                    <h3 class="fw-bold text-white mb-0"><i class="bi bi-database-fill-check text-purple me-2"></i>REGISTRE CENTRAL</h3>
                    <p class="text-muted small mb-0">Données en temps réel extraites de la base de données MySQL</p>
                </div>
                <span class="badge bg-dark text-cyan border border-info px-3 py-2">Statut : Connecté</span>
            </div>
            
            <div class="table-responsive">
                <table class="table custom-table align-middle mb-0">
                    <thead>
                        <tr>
                            <th scope="col">NODE ID</th>
                            <th scope="col">NOM NOMINAL</th>
                            <th scope="col">PRÉNOM DE L'AGENT</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% 
                            ArrayList<User> liste = (ArrayList<User>) request.getAttribute("listeUsers");
                            if(liste != null && !liste.isEmpty()) {
                                for(User u : liste) {
                        %>
                                    <tr>
                                        <td><span class="badge-id">SYS-<%= u.getId() %></span></td>
                                        <td class="fw-bold text-white"><%= u.getNom() %></td>
                                        <td class="text-white"><%= u.getPrenom() %></td>
                                    </tr>
                        <% 
                                }
                            } else { 
                        %>
                            <tr>
                                <td colspan="3" class="text-center text-muted py-5"><i class="bi bi-folder-x me-2"></i>Aucune donnée indexée en mémoire.</td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>