<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="ma.estk.restaurant.model.Utilisateur" %>
<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <title>Gestion des utilisateurs - Restaurant</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

    <%@ include file="/WEB-INF/fragments/header.jsp" %>

    <main class="container">

        <h2>Gestion des utilisateurs</h2>
        <p>Liste des utilisateurs de l'application</p>

        <a href="${pageContext.request.contextPath}/utilisateurs?action=new" class="btn">Ajouter un utilisateur</a>

        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Nom d'utilisateur</th>
                    <th>Rôle</th>
                    <th>Actions</th>
                </tr>
            </thead>

            <tbody>
                <%
                    List<Utilisateur> utilisateurs = (List<Utilisateur>) request.getAttribute("utilisateurs");
                    if (utilisateurs != null && !utilisateurs.isEmpty()) {
                        for (Utilisateur u : utilisateurs) {
                %>
                <tr>
                    <td><%= u.getIdUtilisateur() %></td>
                    <td><%= u.getNomUtilisateur() %></td>
                    <td><%= u.getRole() %></td>
                    <td>
                        <a href="${pageContext.request.contextPath}/utilisateurs?action=edit&id=<%= u.getIdUtilisateur() %>" class="btn">Modifier</a>
                        <a href="${pageContext.request.contextPath}/utilisateurs?action=delete&id=<%= u.getIdUtilisateur() %>" class="btn btn-danger" onclick="return confirm('Voulez-vous vraiment supprimer cet utilisateur ?');">Supprimer</a>
                    </td>
                </tr>
                <%
                        }
                    } else {
                %>
                <tr>
                    <td colspan="4">Aucun utilisateur trouvé.</td>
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
