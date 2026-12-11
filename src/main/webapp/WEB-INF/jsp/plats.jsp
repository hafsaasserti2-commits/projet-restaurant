<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="ma.estk.restaurant.model.Plat" %>
<%@ page import="ma.estk.restaurant.model.Utilisateur" %>
<%
    Utilisateur userPlat = (Utilisateur) session.getAttribute("utilisateurConnecte");
    boolean isAdmin = (userPlat != null && "ADMIN".equalsIgnoreCase(userPlat.getRole()));
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>La Carte - D.H.F Restaurant</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=6">
    <style>
        .search-bar-box {
            margin-bottom: 18px;
            display: flex;
            gap: 12px;
            align-items: center;
        }
        .search-input {
            width: 100%;
            max-width: 420px;
            padding: 12px 16px;
            border: 2px solid #dfd5c9;
            border-radius: 10px;
            font-size: 14.5px;
            background: #ffffff;
            margin: 0 !important;
        }
        .search-input:focus {
            outline: none;
            border-color: #5c1926;
        }
    </style>
</head>
<body>

    <%@ include file="/WEB-INF/fragments/header.jsp" %>

    <main class="container">
        <div class="panel-header">
            <div>
                <h2>La Carte du Restaurant</h2>
                <p style="color:#7c685a;">Entrées, Plats principaux, Snacks, Desserts & Boissons</p>
            </div>
            <% if (isAdmin) { %>
                <a href="${pageContext.request.contextPath}/plats?action=new" class="btn">+ Ajouter à la carte</a>
            <% } %>
        </div>

        <!-- خانة البحث الفوري -->
        <div class="search-bar-box">
            <input type="text" id="searchInput" class="search-input" onkeyup="filtrerTout()" placeholder="🔍 Rechercher un plat, boisson, snack... (Ex: Tajine, Pizza, Jus)">
        </div>

        <!-- أزرار التصنيف -->
        <div style="display: flex; gap: 10px; flex-wrap: wrap; margin-bottom: 24px;">
            <button type="button" class="btn cat-btn" onclick="choisirCategorie('TOUT', this)">Tout voir</button>
            <button type="button" class="btn btn-secondary cat-btn" onclick="choisirCategorie('Entrée', this)">🥗 Entrées</button>
            <button type="button" class="btn btn-secondary cat-btn" onclick="choisirCategorie('Plat principal', this)">🍲 Plats</button>
            <button type="button" class="btn btn-secondary cat-btn" onclick="choisirCategorie('Snack', this)">🌮 Snacks</button>
            <button type="button" class="btn btn-secondary cat-btn" onclick="choisirCategorie('Dessert', this)">🍰 Desserts</button>
            <button type="button" class="btn btn-secondary cat-btn" onclick="choisirCategorie('Boisson', this)">🥤 Boissons</button>
        </div>

        <div class="carte-grid" id="carteGrid">
            <%
                List<Plat> plats = (List<Plat>) request.getAttribute("plats");
                if (plats != null && !plats.isEmpty()) {
                    for (Plat p : plats) {
                        String imgName = (p.getImage() != null && !p.getImage().trim().isEmpty()) ? p.getImage().trim() : "logo.png";
            %>
            <div class="plat-photo-card" data-categorie="<%= p.getCategorie() %>" data-nom="<%= p.getNom().toLowerCase() %>">
                <img src="${pageContext.request.contextPath}/plats?action=photo&name=<%= imgName %>" alt="<%= p.getNom() %>" style="width: 100%; height: 185px; object-fit: cover;">
                <div class="plat-photo-body">
                    <span class="badge-cat"><%= p.getCategorie() %></span>
                    <h4><%= p.getNom() %></h4>
                    <div class="plat-price"><%= p.getPrix() %> DH</div>
                    <div class="plat-actions" style="flex-wrap: wrap;">
                        <a href="${pageContext.request.contextPath}/commandes?action=new&idPlat=<%= p.getIdPlat() %>" class="btn btn-sm" style="background-color: #e3a848; color: #2c1e16;">Commander</a>
                        <% if (isAdmin) { %>
                            <a href="${pageContext.request.contextPath}/plats?action=edit&id=<%= p.getIdPlat() %>" class="btn btn-sm">Modifier</a>
                            <a href="${pageContext.request.contextPath}/plats?action=delete&id=<%= p.getIdPlat() %>" class="btn btn-danger btn-sm" onclick="return confirm('Voulez-vous vraiment supprimer cet article ?');">Supprimer</a>
                        <% } %>
                    </div>
                </div>
            </div>
            <%
                    }
                } else {
            %>
                <p>Aucun article enregistré pour le moment.</p>
            <%
                }
            %>
        </div>

        <p id="aucunResultat" style="display:none; color:#7c685a; font-size:16px; margin-top:20px;">
            Aucun article ne correspond à votre recherche.
        </p>
    </main>

    <script>
        var categorieActuelle = 'TOUT';

        function choisirCategorie(cat, btn) {
            categorieActuelle = cat;
            var btns = document.querySelectorAll('.cat-btn');
            for (var i = 0; i < btns.length; i++) {
                btns[i].classList.add('btn-secondary');
            }
            btn.classList.remove('btn-secondary');
            filtrerTout();
        }

        function filtrerTout() {
            var texte = document.getElementById('searchInput').value.toLowerCase().trim();
            var cartes = document.querySelectorAll('.plat-photo-card');
            var visibles = 0;

            for (var i = 0; i < cartes.length; i++) {
                var carte = cartes[i];
                var catCarte = carte.getAttribute('data-categorie');
                var nomCarte = carte.getAttribute('data-nom');

                var matchCat = (categorieActuelle === 'TOUT' || catCarte === categorieActuelle);
                var matchTexte = (texte === '' || nomCarte.indexOf(texte) !== -1);

                if (matchCat && matchTexte) {
                    carte.style.display = 'flex';
                    visibles++;
                } else {
                    carte.style.display = 'none';
                }
            }

            document.getElementById('aucunResultat').style.display = (visibles === 0) ? 'block' : 'none';
        }
    </script>

    <%@ include file="/WEB-INF/fragments/footer.jsp" %>

</body>
</html>
