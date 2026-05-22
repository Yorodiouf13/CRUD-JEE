<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ajouter un Utilisateur</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body {
            background: #0f111a; /* Fond sombre solide */
            min-height: 100vh;
            color: #ffffff; /* Écriture blanche par défaut */
            font-family: 'Segoe UI', system-ui, sans-serif;
        }
        .glass-nav {
            background: #161925;
            border-bottom: 2px solid #a855f7; /* Ligne violette */
        }
        .glass-card {
            background: #1a1f36;
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 16px;
        }
        .text-cyan {
            color: #06b6d4 !important; /* Couleur cyan bien visible */
        }
        .text-purple {
            color: #c084fc !important; /* Couleur violet clair */
        }
        .btn-neon-purple {
            background: linear-gradient(135deg, #a855f7 0%, #6366f1 100%);
            border: none;
            color: white !important;
            box-shadow: 0 4px 15px rgba(168, 85, 247, 0.4);
        }
        .form-control-dark {
            background: #0f111a;
            border: 1px solid rgba(255, 255, 255, 0.2);
            color: #ffffff !important;
        }
        .form-control-dark:focus {
            background: #0f111a;
            border-color: #a855f7;
            color: #ffffff !important;
            box-shadow: 0 0 8px rgba(168, 85, 247, 0.5);
        }
    </style>
</head>
<body>

    <nav class="navbar navbar-expand-lg navbar-dark glass-nav mb-5 py-3">
        <div class="container">
            <a class="navbar-brand fw-bold text-cyan" href="#"><i class="bi bi-cpu-fill me-2"></i>GesUsers Core</a>
            <div class="navbar-nav ms-auto">
                <a class="nav-link active text-purple fw-bold" href="AddUserServlet"><i class="bi bi-person-plus-fill me-1"></i> Nouveau</a>
                <a class="nav-link text-white" href="ListUserServlet"><i class="bi bi-grid-3x3-gap-fill me-1"></i> Base</a>
                <a class="nav-link text-white" href="UpdateUserServlet"><i class="bi bi-sliders me-1"></i> Éditer</a>
                <a class="nav-link text-white" href="DeleteUserServlet"><i class="bi bi-trash3-fill me-1"></i> Purger</a>
            </div>
        </div>
    </nav>

    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-5">
                <div class="card glass-card p-4 shadow-lg">
                    <div class="text-center mb-4">
                        <div class="d-inline-block p-3 rounded-circle mb-2" style="background: rgba(168, 85, 247, 0.1);">
                            <i class="bi bi-shield-lock-fill text-cyan" style="font-size: 2rem;"></i>
                        </div>
                        <h3 class="fw-bold text-white">INITIALISER PROFIL</h3>
                        <p class="text-muted small">Enregistrement d'un nouvel agent dans le système</p>
                    </div>
                    
                    <% if(request.getAttribute("success") != null) { %>
                        <div class="alert alert-success bg-success bg-opacity-20 border-success text-white small" role="alert">
                            <i class="bi bi-check-circle-fill me-2"></i><%= request.getAttribute("success") %>
                        </div>
                    <% } %>

                    <form action="AddUserServlet" method="post">
                        <div class="mb-3">
                           <label for="nom" class="form-label text-purple small text-uppercase fw-bold">Nom de famille :</label>
                           <input type="text" id="nom" name="nom" class="form-control form-control-dark py-2" placeholder="Ex: KOWALSKI" required>
                        </div>
                        <div class="mb-4">
                            <label for="prenom" class="form-label text-purple small text-uppercase fw-bold">Prénom :</label>
                            <input type="text" id="prenom" name="prenom" class="form-control form-control-dark py-2" placeholder="Ex: Alex" required>
                        </div>
                        <button type="submit" class="btn btn-neon-purple w-100 py-2.5 fw-bold text-uppercase">Injecter les données</button>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>