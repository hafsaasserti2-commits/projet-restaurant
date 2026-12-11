<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="ma.estk.restaurant.model.Utilisateur" %>
<%
    Utilisateur userConnecte = (Utilisateur) session.getAttribute("utilisateurConnecte");
    boolean adminMenu = (userConnecte != null && "ADMIN".equalsIgnoreCase(userConnecte.getRole()));
    String uri = request.getRequestURI();
    String activeStyle = "background-color: #e3a848; color: #2c1e16;";
%>
<nav>
    <a href="${pageContext.request.contextPath}/accueil" style="<%= uri.contains("/accueil") || uri.endsWith("/index.jsp") ? activeStyle : "" %>">Accueil</a>
    <a href="${pageContext.request.contextPath}/plats" style="<%= uri.contains("/plats") ? activeStyle : "" %>">La Carte (Menu)</a>
    <a href="${pageContext.request.contextPath}/commandes?action=new" style="<%= uri.contains("/formCommande") ? activeStyle : "" %>">🛵 Commander (Livraison)</a>
    <a href="${pageContext.request.contextPath}/reservations" style="<%= uri.contains("/reservations") ? activeStyle : "" %>">📅 Réserver</a>
    <a href="${pageContext.request.contextPath}/avis" style="<%= uri.contains("/avis") ? activeStyle : "" %>">⭐ Avis Clients</a>
    <a href="${pageContext.request.contextPath}/accueil#infos-contact">Contact & Horaires</a>

    <% if (adminMenu) { %>
        <a href="${pageContext.request.contextPath}/tables" style="border-left: 1px solid rgba(255,255,255,0.25); padding-left: 18px; <%= uri.contains("/tables") ? activeStyle : "" %>">⚙️ Tables</a>
        <a href="${pageContext.request.contextPath}/commandes" style="<%= uri.contains("/commandes.jsp") || uri.contains("/detailCommande") ? activeStyle : "" %>">⚙️ Commandes</a>
        <a href="${pageContext.request.contextPath}/utilisateurs" style="<%= uri.contains("/utilisateurs") ? activeStyle : "" %>">⚙️ Utilisateurs</a>
    <% } %>

    <% if (userConnecte != null) { %>
        <a href="${pageContext.request.contextPath}/logout">Déconnexion (<%= userConnecte.getNomUtilisateur() %>)</a>
    <% } else { %>
        <a href="${pageContext.request.contextPath}/login" style="<%= uri.contains("/login") ? activeStyle : "" %>">Connexion</a>
    <% } %>
</nav>
