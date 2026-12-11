<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="ma.estk.restaurant.model.TableRestaurant" %>
<%
    TableRestaurant table = (TableRestaurant) request.getAttribute("table");
    boolean isEdit = (table != null);
%>
<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <title><%= isEdit ? "Modifier une table" : "Ajouter une table" %> - Restaurant</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

    <%@ include file="/WEB-INF/fragments/header.jsp" %>

    <main class="container">

        <h2><%= isEdit ? "Modifier la table" : "Ajouter une nouvelle table" %></h2>

        <form action="${pageContext.request.contextPath}/tables" method="post">

            <% if (isEdit) { %>
                <input type="hidden" name="idTable" value="<%= table.getIdTable() %>">
            <% } %>

            <label for="numero">Numéro de la table</label>
            <input type="number"
                   id="numero"
                   name="numero"
                   min="1"
                   value="<%= isEdit ? table.getNumero() : "" %>"
                   required>

            <label for="capacite">Capacité (personnes)</label>
            <input type="number"
                   id="capacite"
                   name="capacite"
                   min="1"
                   value="<%= isEdit ? table.getCapacite() : "" %>"
                   required>

            <label for="etat">État de la table</label>
            <select id="etat" name="etat" required>
                <option value="LIBRE" <%= (isEdit && "LIBRE".equals(table.getEtat())) ? "selected" : "" %>>Libre</option>
                <option value="OCCUPEE" <%= (isEdit && "OCCUPEE".equals(table.getEtat())) ? "selected" : "" %>>Occupée</option>
            </select>

            <button type="submit" class="btn">
                Enregistrer
            </button>

            <a href="${pageContext.request.contextPath}/tables" class="btn">Annuler</a>

        </form>

    </main>

    <%@ include file="/WEB-INF/fragments/footer.jsp" %>

</body>
</html>
