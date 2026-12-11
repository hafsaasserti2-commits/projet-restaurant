<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="ma.estk.restaurant.model.Plat" %>
<%@ page import="ma.estk.restaurant.model.Avis" %>
<%@ page import="ma.estk.restaurant.model.Utilisateur" %>
<%
    Utilisateur userHome = (Utilisateur) session.getAttribute("utilisateurConnecte");
    boolean isAdminHome = (userHome != null && "ADMIN".equalsIgnoreCase(userHome.getRole()));
    List<Plat> plats = (List<Plat>) request.getAttribute("plats");
    List<Avis> listeAvis = (List<Avis>) request.getAttribute("listeAvis");
    Double moyenneAvis = (Double) request.getAttribute("moyenneAvis");
    String heroDishImg = null;
    if (plats != null) {
        for (Plat p : plats) {
            if (p.getImage() != null && p.getImage().contains("_")) {
                heroDishImg = p.getImage();
                break;
            }
        }
    }
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>D.H.F Restaurant - Accueil</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=6">
    <style>
        .hero-pro {
            background: linear-gradient(120deg, rgba(61, 15, 24, 0.93) 0%, rgba(92, 25, 38, 0.86) 100%),
                        url('${pageContext.request.contextPath}/images/hero-bg.jpg') center/cover no-repeat;
            border-radius: 20px;
            padding: 45px 50px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 30px;
            margin-bottom: 34px;
            box-shadow: 0 14px 32px rgba(92, 25, 38, 0.25);
        }
        .hero-dish-circle {
            width: 220px;
            height: 220px;
            border-radius: 50%;
            object-fit: cover;
            border: 5px solid #e3a848;
            box-shadow: 0 12px 28px rgba(0,0,0,0.4);
            flex-shrink: 0;
        }
        .why-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(240px, 1fr)); gap: 20px; margin-bottom: 36px; }
        .why-card { background: #fff; border: 1px solid #ebe3d9; border-radius: 14px; padding: 22px; text-align: center; transition: transform 0.25s; }
        .why-card:hover { transform: translateY(-5px); }
        .avis-home-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(280px, 1fr)); gap: 20px; margin-bottom: 36px; }
        .avis-home-card { background: #fff; border: 1px solid #ebe3d9; border-top: 4px solid #e3a848; border-radius: 14px; padding: 20px; }
        .contact-grid { display: grid; grid-template-columns: 1.1fr 1fr; gap: 24px; background: #fff; border: 1px solid #ebe3d9; border-radius: 16px; padding: 28px; }
        @media (max-width: 850px) {
            .hero-pro { flex-direction: column; text-align: center; padding: 30px 20px; }
            .contact-grid { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>

    <%@ include file="/WEB-INF/fragments/header.jsp" %>

    <main class="container">

        <section class="hero-pro">
            <div style="max-width: 580px;">
                <span class="hero-tag">SAVEURS AUTHENTIQUES & FAIT MAISON</span>
                <h2 style="color:#ffffff !important; font-size:36px; line-height:1.2; margin-bottom:14px;">Bienvenue chez D.H.F Restaurant</h2>
                <p style="color:#f2e4e7; font-size:15.5px; line-height:1.65; margin-bottom:24px;">
                    Savourez nos spécialités marocaines et internationales préparées avec passion.
                    Commandez en ligne en quelques clics et personnalisez chaque plat !
                </p>
                <div class="hero-actions">
                    <a href="${pageContext.request.contextPath}/commandes?action=new" class="btn-gold">🛵 Commander maintenant</a>
                    <a href="${pageContext.request.contextPath}/plats" class="btn-outline-light">Explorer la carte</a>
                </div>
            </div>
            <% if (heroDishImg != null) { %>
                <img src="${pageContext.request.contextPath}/plats?action=photo&name=<%= heroDishImg %>" alt="Spécialité" class="hero-dish-circle">
            <% } else { %>
                <img src="${pageContext.request.contextPath}/images/logo.png" alt="Logo" class="hero-dish-circle">
            <% } %>
        </section>

            <% if (isAdminHome) { %>
        <section style="background:#faf0e1; border:1px solid #e3a848; border-radius:16px; padding:22px; margin-bottom:34px;">
            <div class="panel-header">
                <h3 style="color:#5c1926;">⚙️ Espace Administration — Tableau de Bord</h3>
                <a href="${pageContext.request.contextPath}/commandes" class="btn btn-sm">Gérer les commandes</a>
            </div>
            <div class="cards" style="margin-bottom:0;">
                <div class="card card-green">
                    <h3>💰 Chiffre d'affaires</h3>
                    <p>${chiffreAffaires} DH</p>
                    <a href="${pageContext.request.contextPath}/commandes" class="btn btn-sm">Détails ventes</a>
                </div>
                <div class="card card-burgundy">
                    <h3>🛵 Commandes</h3>
                    <p>${nbCommandes} commande(s)</p>
                    <a href="${pageContext.request.contextPath}/commandes" class="btn btn-sm">Consulter</a>
                </div>
                <div class="card card-gold">
                    <h3>📅 Réservations</h3>
                    <p>${nbReservations} réservation(s)</p>
                    <a href="${pageContext.request.contextPath}/reservations" class="btn btn-sm">Gérer</a>
                </div>
                <div class="card card-green">
                    <h3>🍽️ Carte & Tables</h3>
                    <p>${nbPlats} plats • ${nbTables} tables</p>
                    <a href="${pageContext.request.contextPath}/plats" class="btn btn-sm">Voir la carte</a>
                </div>
            </div>
        </section>
        <% } %>
    

        <section class="why-grid">
            <div class="why-card">
                <div style="font-size:32px; margin-bottom:10px;">🥗</div>
                <h4 style="color:#5c1926; margin-bottom:6px;">Ingrédients Frais</h4>
                <p style="color:#7c685a; font-size:13.5px;">Produits frais sélectionnés chaque matin pour une qualité irréprochable.</p>
            </div>
            <div class="why-card">
                <div style="font-size:32px; margin-bottom:10px;">👨‍🍳</div>
                <h4 style="color:#5c1926; margin-bottom:6px;">100% Personnalisable</h4>
                <p style="color:#7c685a; font-size:13.5px;">Choisissez vos ingrédients préférés pour chaque plat, pizza ou boisson.</p>
            </div>
            <div class="why-card">
                <div style="font-size:32px; margin-bottom:10px;">🛵</div>
                <h4 style="color:#5c1926; margin-bottom:6px;">Livraison Rapide</h4>
                <p style="color:#7c685a; font-size:13.5px;">Vos plats chauds livrés directement chez vous partout à Khénifra.</p>
            </div>
        </section>
               <section style="display: grid; grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); gap: 45px; align-items: center; background: #ffffff; border: 1px solid #ebe3d9; border-radius: 20px; padding: 40px; margin-bottom: 38px; box-shadow: 0 10px 28px rgba(44, 30, 22, 0.05);">
            
            <!-- العمود 1: صورتين متراكبين -->
            <div style="position: relative; min-height: 360px; display: flex; align-items: center;">
                <img src="${pageContext.request.contextPath}/images/chef1.jpg" alt="Notre Chef" 
                     style="width: 78%; height: 330px; object-fit: cover; border-radius: 18px; box-shadow: 0 12px 26px rgba(0,0,0,0.18);">
                
                <img src="${pageContext.request.contextPath}/images/chef2.jpg" alt="Pâtisserie fine" 
                     style="width: 52%; height: 210px; object-fit: cover; border-radius: 16px; border: 5px solid #ffffff; position: absolute; right: 0; bottom: -10px; box-shadow: 0 12px 26px rgba(0,0,0,0.22);">
            </div>

            <!-- العمود 2: النص والزر -->
            <div>
                <span style="color: #e3a848; font-weight: 700; font-size: 13px; letter-spacing: 1.5px; text-transform: uppercase;">Notre Savoir-Faire</span>
                <h2 style="font-family: 'Playfair Display', serif; color: #5c1926; font-size: 32px; line-height: 1.25; margin: 10px 0 16px;">
                    La passion du goût, le plaisir du partage
                </h2>
                <p style="color: #5a4a40; font-size: 16px; line-height: 1.75; margin-bottom: 24px;">
                    Des saveurs authentiques, préparées avec soin et servies avec le sourire. 
                    Chez <strong>D.H.F Restaurant</strong>, chaque plat est cuisiné à la minute avec des produits frais, comme à la maison.
                </p>
                <div style="display: flex; gap: 12px; flex-wrap: wrap;">
                    <a href="${pageContext.request.contextPath}/plats" class="btn">Découvrir toute la carte</a>
                    <a href="${pageContext.request.contextPath}/commandes?action=new" class="btn btn-secondary">🛵 Commander</a>
                </div>
            </div>

        </section>
       

                <section style="margin-bottom: 38px;">
            <div class="panel-header">
                <div>
                    <h2>Ce que disent nos clients</h2>
                    <p style="color:#7c685a;">Note moyenne : <strong style="color:#5c1926;">⭐ <%= moyenneAvis != null ? moyenneAvis : 5.0 %> / 5</strong></p>
                </div>
                <a href="${pageContext.request.contextPath}/avis" class="btn btn-secondary">⭐ Laisser un avis</a>
            </div>
            <div class="avis-home-grid">
                <%
                    if (listeAvis != null && !listeAvis.isEmpty()) {
                        int maxAvis = 0;
                        for (Avis a : listeAvis) {
                            if (maxAvis >= 3) break;
                            maxAvis++;
                            StringBuilder stars = new StringBuilder();
                            for (int i = 1; i <= 5; i++) {
                                stars.append(i <= a.getNote() ? "★" : "☆");
                            }
                %>
                <div class="avis-home-card">
                    <div style="color:#e3a848; font-size:20px; margin-bottom:8px;"><%= stars.toString() %></div>
                    <p style="color:#5a4a40; font-size:14px; line-height:1.5; margin-bottom:12px;"><%= a.getCommentaire() %></p>
                    <strong style="color:#5c1926; font-size:14px;">— <%= a.getNomClient() %></strong>
                </div>
                <%
                        }
                    }
                %>
            </div>
        </section>

    </main>

    <%@ include file="/WEB-INF/fragments/footer.jsp" %>

</body>
</html>
        