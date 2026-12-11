<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Connexion - D.H.F Restaurant</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=6">
</head>

<body style="background: linear-gradient(135deg, #5c1926 0%, #3d0f18 100%); display: flex; justify-content: center; align-items: center; min-height: 100vh; padding: 20px;">

    <div style="width: 100%; max-width: 430px;">

        <form action="${pageContext.request.contextPath}/login" method="post" style="text-align: left; border-top: 5px solid #e3a848; box-shadow: 0 15px 35px rgba(0,0,0,0.35);">
            
            <div style="text-align: center; margin-bottom: 22px;">
                <img src="${pageContext.request.contextPath}/images/logo.png" alt="D.H.F Restaurant" style="width: 85px; height: 85px; border-radius: 50%; object-fit: cover; border: 3px solid #e3a848; margin-bottom: 10px;">
                <h2 style="font-family: 'Playfair Display', Georgia, serif; color: #5c1926; font-size: 26px; margin-bottom: 4px;">D.H.F Restaurant</h2>
                <p style="color: #8c786a; font-size: 13px;">Connectez-vous à votre espace de gestion</p>
            </div>

            <% if (request.getAttribute("erreur") != null) { %>
                <p style="background-color: #fdf3f3; color: #b83b3b; padding: 10px; border-radius: 8px; font-weight: 600; font-size: 13px; margin-bottom: 14px; text-align: center; border: 1px solid #f2d5d5;">
                    <%= request.getAttribute("erreur") %>
                </p>
            <% } %>

            <label for="username">Nom d'utilisateur</label>
            <input type="text" id="username" name="username" placeholder="Entrez votre nom d'utilisateur" required>

            <label for="password">Mot de passe</label>
            <input type="password" id="password" name="password" placeholder="Entrez votre mot de passe" required>

            <button type="submit" class="btn" style="width: 100%; padding: 12px; font-size: 15px; margin-top: 6px;">
                Se connecter
            </button>

            <div style="text-align: center; margin-top: 16px;">
                <a href="${pageContext.request.contextPath}/accueil" style="color: #8c786a; font-size: 13px; text-decoration: none;">← Retour à l'accueil</a>
            </div>

        </form>

    </div>

</body>
</html>
