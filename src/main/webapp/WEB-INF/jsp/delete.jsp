<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Supprimer un Utilisateur</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body { background: #0f111a; min-height: 100vh; color: #ffffff; font-family: 'Segoe UI', system-ui, sans-serif; }
        .glass-nav { background: #161925; border-bottom: 2px solid #ef4444; }
        .glass-card { background: #1a1f36; border: 1px solid rgba(255, 255, 255, 0.1); border-radius: 16px; }
        .text-cyan { color: #06b6d4 !important; }
        .btn-neon-red { background: linear-gradient(135deg, #ef4444 0%, #b91c1c 100%); border: none; color: white !important; box-shadow: 0 4px 15px rgba(239, 68, 68, 0.4); }
        .form-control-dark { background: #0f111a; border: 1px solid rgba(255, 255, 255, 0.2); color: #ffffff !important; }
        .form-control-dark:focus { background: #0f111a; border-color: #ef4444; color: #ffffff !important; box-shadow: 0 0 8px rgba(239, 68, 68, 0.5); }
    </style>
</head>
<body>

    <nav class="navbar navbar-expand-lg navbar-dark glass-nav mb-5 py-3">
        <div class="container">
            <a class="navbar-brand fw-bold text-cyan" href="#"><i class="bi bi-cpu-fill me-2"></i>GesUsers Core</a>
            <div class="navbar-nav ms-auto">
                <a class="nav-link text-white" href="AddUserServlet"><i class="bi bi-person-plus-fill me-1"></i> Nouveau</a>
                <a class="nav-link text-white" href="ListUserServlet"><i class="bi bi-grid-3x3-gap-fill me-1"></i> Base</a>
                <a class="nav-link text-white" href="UpdateUserServlet"><i class="bi bi-sliders me-1"></i> Éditer</a>
                <a class="nav-link active text-danger fw-bold" href="DeleteUserServlet"><i class="bi bi-trash3-fill me-1"></i> Purger</a>
            </div>
        </div>
    </nav>

    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-5">
                <div class="card glass-card p-4 shadow-lg">
                    <div class="text-center mb-4">
                        <div class="d-inline-block p-3 rounded-circle mb-2" style="background: rgba(239, 68, 68, 0.1);">
                            <i class="bi bi-exclamation-triangle text-danger" style="font-size: 2rem;"></i>
                        </div>
                        <h3 class="fw-bold text-danger">REVOCATION AGENT</h3>
                        <p class="text-muted small">Suppression définitive d'un profil de la base</p>
                    </div>
                    
                    <% if(request.getAttribute("success") != null) { %>
                        <div class="alert alert-success bg-success bg-opacity-20 border-success text-white small" role="alert">
                            <i class="bi bi-check-circle-fill me-2"></i><%= request.getAttribute("success") %>
                        </div>
                    <% } %>

                    <form action="DeleteUserServlet" method="post">
                        <div class="mb-3">
                           <label for="nom" class="form-label text-danger small text-uppercase fw-bold">Confirmer le Nom :</label>
                           <input type="text" id="nom" name="nom" class="form-control form-control-dark py-2" placeholder="NOM" required>
                        </div>
                         <div class="mb-4">
                           <label for="prenom" class="form-label text-danger small text-uppercase fw-bold">Confirmer le Prénom :</label>
                           <input type="text" id="prenom" name="prenom" class="form-control form-control-dark py-2" placeholder="PRÉNOM" required>
                        </div>
                        <button type="submit" class="btn btn-neon-red w-100 py-2.5 fw-bold text-uppercase">Exterminer du système</button>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>