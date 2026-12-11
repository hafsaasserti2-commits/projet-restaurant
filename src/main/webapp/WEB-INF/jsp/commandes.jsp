<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="ma.estk.restaurant.model.Commande" %>
<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <title>Commandes - D.H.F Restaurant</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=6">
</head>

<body>

    <%@ include file="/WEB-INF/fragments/header.jsp" %>

    <main class="container">

        <div class="panel-header">
            <div>
                <h2>Gestion des commandes</h2>
                <p style="color:#7c685a;">Commandes sur place & Livraisons à domicile</p>
            </div>
            <a href="${pageContext.request.contextPath}/commandes?action=new" class="btn">+ Nouvelle commande</a>
        </div>

        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Type / Client</th>
                    <th>Date</th>
                    <th>Statut</th>
                    <th>Total</th>
                    <th>Actions</th>
                </tr>
            </thead>

            <tbody>
                <%
                    List<Commande> commandes = (List<Commande>) request.getAttribute("commandes");
                    if (commandes != null && !commandes.isEmpty()) {
                        for (Commande c : commandes) {
                            boolean isLiv = "LIVRAISON".equalsIgnoreCase(c.getTypeCommande());
                %>
                <tr>
                    <td>#<%= c.getIdCommande() %></td>
                    <td>
                        <% if (isLiv) { %>
                            <strong>🛵 Livraison :</strong> <%= c.getClientNom() %> (<%= c.getClientTel() %>)<br>
                            <small style="color:#7c685a;"><%= c.getClientAdresse() %></small>
                        <% } else { %>
                            <strong>🍽️ Sur place :</strong> Table <%= c.getNumeroTable() %>
                        <% } %>
                    </td>
                    <td><%= c.getDateCommande() %></td>
                    <td><%= c.getStatut() %></td>
                    <td><strong><%= c.getTotal() %> DH</strong></td>
                    <td>
                        <a href="${pageContext.request.contextPath}/commandes?action=details&id=<%= c.getIdCommande() %>" class="btn btn-sm">Détails</a>
                        <a href="${pageContext.request.contextPath}/commandes?action=delete&id=<%= c.getIdCommande() %>" class="btn btn-danger btn-sm" onclick="return confirm('Supprimer cette commande ?');">Supprimer</a>
                    </td>
                </tr>
                <%
                        }
                    } else {
                %>
                <tr>
                    <td colspan="6">Aucune commande trouvée.</td>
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
