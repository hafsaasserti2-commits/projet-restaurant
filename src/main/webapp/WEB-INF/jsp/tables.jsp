<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="ma.estk.restaurant.model.TableRestaurant" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Gestion des tables - Restaurant</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

    <%@ include file="/WEB-INF/fragments/header.jsp" %>
    

    <main class="container">
        <h2>Gestion des tables</h2>
        <p>Liste des tables du restaurant</p>

        <a href="${pageContext.request.contextPath}/tables?action=new" class="btn">Ajouter une table</a>

        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Numéro</th>
                    <th>Capacité</th>
                    <th>État</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <%
                    List<TableRestaurant> tables = (List<TableRestaurant>) request.getAttribute("tables");
                    if (tables != null && !tables.isEmpty()) {
                        for (TableRestaurant t : tables) {
                %>
                <tr>
                    <td><%= t.getIdTable() %></td>
                    <td>Table <%= t.getNumero() %></td>
                    <td><%= t.getCapacite() %> personnes</td>
                    <td><%= t.getEtat() %></td>
                    <td>
                        <a href="${pageContext.request.contextPath}/tables?action=edit&id=<%= t.getIdTable() %>" class="btn">Modifier</a>
                        <a href="${pageContext.request.contextPath}/tables?action=delete&id=<%= t.getIdTable() %>" class="btn btn-danger" onclick="return confirm('Voulez-vous vraiment supprimer cette table ?');">Supprimer</a>
                    </td>
                </tr>
                <%
                        }
                    } else {
                %>
                <tr>
                    <td colspan="5">Aucune table trouvée.</td>
                </tr>
                <%
                    }
                %>
            </tbody>
        </table>
    </main>

<%@ include file="/WEB-INF/fragments/footer.jsp" %>


</body>
</html>
