<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="ma.estk.restaurant.model.Avis" %>
<%@ page import="ma.estk.restaurant.model.Utilisateur" %>
<%
    Utilisateur userAvis = (Utilisateur) session.getAttribute("utilisateurConnecte");
    boolean isAdminAvis = (userAvis != null && "ADMIN".equalsIgnoreCase(userAvis.getRole()));
    Double moyenne = (Double) request.getAttribute("moyenne");
    List<Avis> listeAvis = (List<Avis>) request.getAttribute("listeAvis");
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Avis & Évaluations - D.H.F Restaurant</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=6">
    <style>
        .star-rating { display: flex; flex-direction: row-reverse; justify-content: flex-end; gap: 6px; margin: 8px 0 18px; }
        .star-rating input { display: none; }
        .star-rating label { font-size: 36px; color: #dfd5c9; cursor: pointer; margin: 0 !important; }
        .star-rating input:checked ~ label, .star-rating label:hover, .star-rating label:hover ~ label { color: #e3a848; }
        .stars-display { color: #e3a848; font-size: 20px; letter-spacing: 2px; }
        .avis-grid { display: grid; grid-template-columns: 1fr 1.3fr; gap: 24px; align-items: start; }
        .avis-item { background: #ffffff; border: 1px solid #ebe3d9; border-left: 4px solid #e3a848; border-radius: 12px; padding: 18px; margin-bottom: 14px; }
        @media (max-width: 850px) { .avis-grid { grid-template-columns: 1fr; } }
    </style>
</head>
<body>

    <%@ include file="/WEB-INF/fragments/header.jsp" %>

    <main class="container">

        <div class="panel-header">
            <div>
                <h2>Avis & Évaluations des Clients</h2>
                <p style="color:#7c685a;">Note moyenne du restaurant : <strong style="color:#5c1926; font-size:18px;">⭐ <%= moyenne != null ? moyenne : 0.0 %> / 5</strong> (<%= listeAvis != null ? listeAvis.size() : 0 %> avis)</p>
            </div>
        </div>

        <div class="avis-grid">

            <form action="${pageContext.request.contextPath}/avis" method="post" style="max-width: 100%;">
                <h3 style="font-family: 'Playfair Display', serif; color:#5c1926; margin-bottom:12px;">Donnez votre avis</h3>

                <label for="nom_client">Votre Nom</label>
                <input type="text" id="nom_client" name="nom_client" placeholder="Ex: Salma Benali" required>

                <label>Combien d'étoiles donnez-vous à D.H.F Restaurant ?</label>
                <div class="star-rating">
                    <input type="radio" id="star5" name="note" value="5" required><label for="star5">★</label>
                    <input type="radio" id="star4" name="note" value="4"><label for="star4">★</label>
                    <input type="radio" id="star3" name="note" value="3"><label for="star3">★</label>
                    <input type="radio" id="star2" name="note" value="2"><label for="star2">★</label>
                    <input type="radio" id="star1" name="note" value="1"><label for="star1">★</label>
                </div>

                <label for="commentaire">Votre commentaire</label>
                <textarea id="commentaire" name="commentaire" rows="3" placeholder="Partagez votre expérience..." required></textarea>

                <button type="submit" class="btn" style="width:100%; padding:12px;">Publier mon évaluation</button>
            </form>

            <div>
                <h3 style="font-family: 'Playfair Display', serif; color:#5c1926; margin-bottom:14px;">Ce que disent nos clients</h3>
                <%
                    if (listeAvis != null && !listeAvis.isEmpty()) {
                        for (Avis a : listeAvis) {
                            StringBuilder etoiles = new StringBuilder();
                            for (int i = 1; i <= 5; i++) {
                                etoiles.append(i <= a.getNote() ? "★" : "☆");
                            }
                %>
                <div class="avis-item">
                    <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:6px;">
                        <strong style="font-size:16px; color:#2c1e16;"><%= a.getNomClient() %></strong>
                        <span class="stars-display"><%= etoiles.toString() %></span>
                    </div>
                    <p style="color:#5a4a40; font-size:14px; line-height:1.5; margin-bottom:8px;"><%= a.getCommentaire() %></p>
                    <div style="display:flex; justify-content:space-between; align-items:center;">
                        <small style="color:#9c8878;"><%= a.getDateAvis() %></small>
                        <% if (isAdminAvis) { %>
                            <a href="${pageContext.request.contextPath}/avis?action=delete&id=<%= a.getIdAvis() %>" class="btn btn-danger btn-sm" onclick="return confirm('Supprimer cet avis ?');">Supprimer</a>
                        <% } %>
                    </div>
                </div>
                <%
                        }
                    } else {
                %>
                    <p>Aucun avis pour le moment. Soyez le premier à noter notre restaurant !</p>
                <%
                    }
                %>
            </div>

        </div>

    </main>

    <%@ include file="/WEB-INF/fragments/footer.jsp" %>

</body>
</html>
