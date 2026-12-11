<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="ma.estk.restaurant.model.Plat" %>
<%
    Plat plat = (Plat) request.getAttribute("plat");
    boolean isEdit = (plat != null);
%>
<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <title><%= isEdit ? "Modifier un article" : "Ajouter à la carte" %> - D.H.F Restaurant</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=6">
</head>

<body>

    <%@ include file="/WEB-INF/fragments/header.jsp" %>

    <main class="container">

        <h2><%= isEdit ? "Modifier : " + plat.getNom() : "Ajouter un plat, snack, dessert ou boisson" %></h2>

        <form action="${pageContext.request.contextPath}/plats" method="post" enctype="multipart/form-data">

            <% if (isEdit) { %>
                <input type="hidden" name="idPlat" value="<%= plat.getIdPlat() %>">
                <input type="hidden" name="ancienneImage" value="<%= plat.getImage() != null ? plat.getImage() : "" %>">
            <% } %>

            <label for="categorie">Catégorie</label>
            <select id="categorie" name="categorie" required>
                <option value="Entrée" <%= (isEdit && "Entrée".equals(plat.getCategorie())) ? "selected" : "" %>>Entrée</option>
                <option value="Plat principal" <%= (isEdit && "Plat principal".equals(plat.getCategorie())) ? "selected" : "" %>>Plat principal</option>
                <option value="Snack" <%= (isEdit && "Snack".equals(plat.getCategorie())) ? "selected" : "" %>>Snack</option>
                <option value="Dessert" <%= (isEdit && "Dessert".equals(plat.getCategorie())) ? "selected" : "" %>>Dessert</option>
                <option value="Boisson" <%= (isEdit && "Boisson".equals(plat.getCategorie())) ? "selected" : "" %>>Boisson</option>
            </select>

            <label for="nom">Nom</label>
            <input type="text" id="nom" name="nom" value="<%= isEdit ? plat.getNom() : "" %>" required>

            <label for="prix">Prix (DH)</label>
            <input type="number" id="prix" name="prix" step="0.01" min="0" value="<%= isEdit ? plat.getPrix() : "" %>" required>

            <label for="imageFile">Choisir la photo depuis votre PC</label>
            <input type="file" id="imageFile" name="imageFile" accept="image/*" <%= isEdit ? "" : "required" %>>

            <label for="description">Description</label>
            <input type="text" id="description" name="description" value="<%= (isEdit && plat.getDescription() != null) ? plat.getDescription() : "" %>">

            <label for="disponible">Disponibilité</label>
            <select id="disponible" name="disponible" required>
                <option value="true" <%= (isEdit && plat.isDisponible()) ? "selected" : "" %>>Disponible</option>
                <option value="false" <%= (isEdit && !plat.isDisponible()) ? "selected" : "" %>>Indisponible</option>
            </select>

            <button type="submit" class="btn">Enregistrer</button>
            <a href="${pageContext.request.contextPath}/plats" class="btn btn-secondary">Annuler</a>

        </form>

    </main>

    <%@ include file="/WEB-INF/fragments/footer.jsp" %>

</body>
</html>
