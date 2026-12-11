<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="ma.estk.restaurant.model.Commande" %>
<%@ page import="ma.estk.restaurant.model.LigneCommande" %>
<%@ page import="ma.estk.restaurant.model.Utilisateur" %>
<%
    Commande commande = (Commande) request.getAttribute("commande");
    List<LigneCommande> lignes = (List<LigneCommande>) request.getAttribute("lignes");
    Utilisateur userDet = (Utilisateur) session.getAttribute("utilisateurConnecte");
    boolean isAdminDet = (userDet != null && "ADMIN".equalsIgnoreCase(userDet.getRole()));
%>
<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <title>Facture N° <%= commande != null ? commande.getIdCommande() : "" %> - D.H.F Restaurant</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=6">
    <style>
        .facture-box {
            background: #ffffff;
            border: 1px solid #ebe3d9;
            border-top: 5px solid #5c1926;
            border-radius: 14px;
            padding: 32px;
            max-width: 820px;
            margin: 0 auto;
            box-shadow: 0 8px 24px rgba(44, 30, 22, 0.06);
        }
        .facture-head {
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 2px dashed #e3a848;
            padding-bottom: 18px;
            margin-bottom: 20px;
        }
        .statut-badge {
            display: inline-block;
            padding: 5px 14px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 700;
            background: #faf0e1;
            color: #b5791c;
        }
        .statut-badge.livree {
            background: #e6f4ef;
            color: #2e7d67;
        }
        .admin-status-bar {
            background: #faf6f1;
            border: 1px solid #dfd5c9;
            border-radius: 10px;
            padding: 14px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 10px;
        }
        @media print {
            header, nav, footer, .no-print {
                display: none !important;
            }
            body {
                background: #ffffff !important;
            }
            .facture-box {
                box-shadow: none !important;
                border: 1px solid #ccc !important;
                width: 100% !important;
                max-width: 100% !important;
            }
        }
    </style>
</head>

<body>

    <%@ include file="/WEB-INF/fragments/header.jsp" %>

    <main class="container">

        <% if (commande != null) {
            boolean isLiv = "LIVRAISON".equalsIgnoreCase(commande.getTypeCommande());
            boolean isDone = "LIVREE".equalsIgnoreCase(commande.getStatut()) || "PAYEE".equalsIgnoreCase(commande.getStatut());
        %>

        <!-- شريط تغيير حالة الطلب كيظهر غير للمدير -->
        <% if (isAdminDet) { %>
        <div class="admin-status-bar no-print" style="max-width: 820px; margin: 0 auto 20px;">
            <strong style="color:#5c1926;">⚙️ Suivi de commande (Admin) :</strong>
            <div style="display:flex; gap:8px; flex-wrap:wrap;">
                <a href="${pageContext.request.contextPath}/commandes?action=statut&id=<%= commande.getIdCommande() %>&etat=EN_PREPARATION" class="btn btn-sm btn-secondary">👨‍🍳 En préparation</a>
                <a href="${pageContext.request.contextPath}/commandes?action=statut&id=<%= commande.getIdCommande() %>&etat=EN_LIVRAISON" class="btn btn-sm" style="background:#e3a848; color:#2c1e16;">🛵 En livraison</a>
                <a href="${pageContext.request.contextPath}/commandes?action=statut&id=<%= commande.getIdCommande() %>&etat=LIVREE" class="btn btn-sm" style="background:#2e7d67;">✅ Livrée / Payée</a>
            </div>
        </div>
        <% } %>

        <!-- ورقة الفاتورة القابلة للطباعة -->
        <div class="facture-box">

            <div class="facture-head">
                <div style="display:flex; align-items:center; gap:14px;">
                    <img src="${pageContext.request.contextPath}/images/logo.png" alt="Logo" style="width:60px; height:60px; border-radius:50%; object-fit:cover; border:2px solid #e3a848;">
                    <div>
                        <h2 style="margin-bottom:2px; font-size:24px;">D.H.F RESTAURANT</h2>
                        <p style="color:#8c786a; font-size:12.5px;">Khénifra, Maroc • Tél: 05 35 00 00 00</p>
                    </div>
                </div>
                <div style="text-align:right;">
                    <h3 style="color:#5c1926; font-size:18px; margin-bottom:4px;">FACTURE N° #<%= commande.getIdCommande() %></h3>
                    <span class="statut-badge <%= isDone ? "livree" : "" %>"><%= commande.getStatut() %></span>
                </div>
            </div>

            <div style="margin-bottom: 20px; font-size: 14.5px; line-height: 1.7;">
                <p><strong>Date & Heure :</strong> <%= commande.getDateCommande() %></p>
                <% if (isLiv) { %>
                    <p><strong>Mode :</strong> 🛵 Livraison à domicile</p>
                    <p><strong>Client :</strong> <%= commande.getClientNom() %> (<%= commande.getClientTel() %>)</p>
                    <p><strong>Adresse :</strong> <%= commande.getClientAdresse() %></p>
                <% } else { %>
                    <p><strong>Mode :</strong> 🍽️ Service sur place — <strong>Table N° <%= commande.getNumeroTable() %></strong></p>
                <% } %>
            </div>

            <table>
                <thead>
                    <tr>
                        <th>Article</th>
                        <th>Personnalisation</th>
                        <th>Prix unitaire</th>
                        <th>Qté</th>
                        <th>Sous-total</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        if (lignes != null && !lignes.isEmpty()) {
                            for (LigneCommande l : lignes) {
                    %>
                    <tr>
                        <td><strong><%= l.getNomPlat() %></strong></td>
                        <td style="color: #5c1926; font-size: 13px;"><%= (l.getRemarques() != null && !l.getRemarques().isEmpty()) ? l.getRemarques() : "Standard" %></td>
                        <td><%= l.getPrixUnitaire() %> DH</td>
                        <td><%= l.getQuantite() %></td>
                        <td><strong><%= l.getSousTotal() %> DH</strong></td>
                    </tr>
                    <%
                            }
                        }
                    %>
                </tbody>
            </table>

            <div style="margin-top: 22px; padding-top: 16px; border-top: 2px solid #ebe3d9; display: flex; justify-content: space-between; align-items: center;">
                <p style="color:#8c786a; font-size:13px;">Merci pour votre visite chez D.H.F Restaurant !</p>
                <div style="background:#5c1926; color:#ffffff; padding:12px 22px; border-radius:10px; font-size:18px; font-weight:700;">
                    TOTAL : <%= commande.getTotal() %> DH
                </div>
            </div>

        </div>

        <div class="no-print" style="max-width: 820px; margin: 22px auto 0; display: flex; gap: 12px; flex-wrap: wrap;">
            <button type="button" onclick="window.print()" class="btn" style="background-color: #e3a848; color: #2c1e16;">🖨️ Imprimer la facture (PDF)</button>
            <a href="${pageContext.request.contextPath}/plats" class="btn">Retour à la carte</a>
            <a href="${pageContext.request.contextPath}/commandes" class="btn btn-secondary">Liste des commandes</a>
        </div>

        <% } %>

    </main>

    <%@ include file="/WEB-INF/fragments/footer.jsp" %>

</body>
</html>
