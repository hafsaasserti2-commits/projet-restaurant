<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="ma.estk.restaurant.model.Utilisateur" %>
<%
    Utilisateur utilisateur = (Utilisateur) request.getAttribute("utilisateur");
    boolean isEdit = (utilisateur != null);
%>
<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <title><%= isEdit ? "Modifier un utilisateur" : "Ajouter un utilisateur" %> - Restaurant</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

    <%@ include file="/WEB-INF/fragments/header.jsp" %>

    <main class="container">

        <h2><%= isEdit ? "Modifier l'utilisateur" : "Ajouter un utilisateur" %></h2>

        <form action="${pageContext.request.contextPath}/utilisateurs" method="post">

            <% if (isEdit) { %>
                <input type="hidden" name="idUtilisateur" value="<%= utilisateur.getIdUtilisateur() %>">
            <% } %>

            <label for="nom">Nom d'utilisateur</label>
            <input type="text"
                   id="nom"
                   name="nom_utilisateur"
                   placeholder="Entrez le nom d'utilisateur"
                   value="<%= isEdit ? utilisateur.getNomUtilisateur() : "" %>"
                   required>

            <label for="password">Mot de passe <%= isEdit ? "(laisser vide pour ne pas changer)" : "" %></label>
            <input type="password"
                   id="password"
                   name="mot_de_passe"
                   placeholder="Entrez le mot de passe"
                   <%= isEdit ? "" : "required" %>>

            <label for="role">Rôle</label>
            <select id="role" name="role" required>
                <option value="">Choisir un rôle</option>
                <option value="ADMIN" <%= (isEdit && "ADMIN".equals(utilisateur.getRole())) ? "selected" : "" %>>Administrateur</option>
                <option value="SERVEUR" <%= (isEdit && "SERVEUR".equals(utilisateur.getRole())) ? "selected" : "" %>>Serveur</option>
            </select>

            <button type="submit" class="btn">
                Enregistrer
            </button>

            <a href="${pageContext.request.contextPath}/utilisateurs" class="btn">Annuler</a>

        </form>

    </main>

    <%@ include file="/WEB-INF/fragments/footer.jsp" %>

</body>
</html>
