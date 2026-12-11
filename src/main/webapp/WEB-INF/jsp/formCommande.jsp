<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="ma.estk.restaurant.model.TableRestaurant" %>
<%@ page import="ma.estk.restaurant.model.Plat" %>
<%
    String selectedPlatId = (String) request.getAttribute("selectedPlatId");
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Commander en ligne - D.H.F Restaurant</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=6">
    <style>
        .order-layout { display: grid; grid-template-columns: 1.2fr 1fr; gap: 24px; align-items: start; }
        .mode-switch { display: flex; gap: 12px; margin-bottom: 20px; }
        .mode-btn { flex: 1; padding: 12px; border: 2px solid #5c1926; border-radius: 10px; background: #fff; color: #5c1926; font-weight: 700; cursor: pointer; text-align: center; }
        .mode-btn.active { background: #5c1926; color: #fff; }
        .options-box { background: #faf6f1; border: 1px solid #e3a848; border-radius: 10px; padding: 16px; margin: 10px 0 18px; }
        .check-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(175px, 1fr)); gap: 8px; margin-bottom: 12px; }
        .panier-box { background: #fff; border: 1px solid #ebe3d9; border-top: 4px solid #e3a848; border-radius: 14px; padding: 24px; }
        .total-banner { background: #5c1926; color: #fff; padding: 16px; border-radius: 10px; display: flex; justify-content: space-between; margin: 18px 0; font-size: 18px; font-weight: 700; }
        @media (max-width: 850px) { .order-layout { grid-template-columns: 1fr; } }
    </style>
</head>
<body>

    <%@ include file="/WEB-INF/fragments/header.jsp" %>

    <main class="container">
        <h2>Commander votre repas</h2>
        <p style="color:#7c685a;">Ajoutez plusieurs plats, snacks, desserts ou boissons et personnalisez chacun selon vos envies.</p>

        <form action="${pageContext.request.contextPath}/commandes" method="post" style="max-width: 100%; background: transparent; border: none; padding: 0; box-shadow: none;">
            <div class="order-layout">

                <div class="panel" style="border-top: 4px solid #5c1926;">
                    <input type="hidden" id="type_commande" name="type_commande" value="LIVRAISON">

                    <div class="mode-switch">
                        <div id="btnLivraison" class="mode-btn active" onclick="choisirMode('LIVRAISON')">🛵 Livraison à domicile</div>
                        <div id="btnSurPlace" class="mode-btn" onclick="choisirMode('SUR_PLACE')">🍽️ Sur place (Table)</div>
                    </div>

                    <div id="blocLivraison">
                        <label for="client_nom">Votre Nom complet</label>
                        <input type="text" id="client_nom" name="client_nom" placeholder="Ex: Salma Benali" required>

                        <label for="client_tel">Numéro de téléphone</label>
                        <input type="tel" id="client_tel" name="client_tel" placeholder="Ex: 06 12 34 56 78" required>

                        <label for="client_adresse">Adresse de livraison</label>
                        <input type="text" id="client_adresse" name="client_adresse" placeholder="Quartier, Rue, N°..." required>
                    </div>

                    <div id="blocSurPlace" style="display:none;">
                        <label for="id_table">Numéro de table</label>
                        <select id="id_table" name="id_table">
                            <option value="">Choisir une table</option>
                            <%
                                List<TableRestaurant> tables = (List<TableRestaurant>) request.getAttribute("tables");
                                if (tables != null) {
                                    for (TableRestaurant t : tables) {
                            %>
                            <option value="<%= t.getIdTable() %>">Table <%= t.getNumero() %> (<%= t.getCapacite() %> places)</option>
                            <%
                                    }
                                }
                            %>
                        </select>
                    </div>

                    <label for="plat">Choisir un article à ajouter</label>
                    <select id="plat" name="id_plat" onchange="afficherOptions()">
                        <option value="" data-cat="" data-nom="" data-prix="0">-- Sélectionner un plat, snack, dessert ou boisson --</option>
                        <%
                            List<Plat> plats = (List<Plat>) request.getAttribute("plats");
                            if (plats != null) {
                                for (Plat p : plats) {
                                    if (p.isDisponible()) {
                                        boolean isSelected = (selectedPlatId != null && selectedPlatId.equals(String.valueOf(p.getIdPlat())));
                        %>
                        <option value="<%= p.getIdPlat() %>" data-cat="<%= p.getCategorie() %>" data-nom="<%= p.getNom() %>" data-prix="<%= p.getPrix() %>" <%= isSelected ? "selected" : "" %>>
                            [<%= p.getCategorie() %>] <%= p.getNom() %> - <%= p.getPrix() %> DH
                        </option>
                        <%
                                    }
                                }
                            }
                        %>
                    </select>

                    <div id="zonePersonnalisation" class="options-box" style="display:none;">
                        <h4 id="titreOptions" style="color:#5c1926; margin-bottom:10px;">Personnalisez cet article :</h4>
                        <div id="listeCheckboxes" class="check-grid"></div>
                        <label for="note_libre" style="font-size:13px;">Autre précision (facultatif)</label>
                        <input type="text" id="note_libre" name="note_libre" placeholder="Ex: Bien cuit, sans sel..." style="margin-bottom:0;">
                    </div>

                    <label for="quantite">Quantité</label>
                    <input type="number" id="quantite" name="quantite" min="1" value="1">

                    <button type="button" class="btn" style="background-color: #e3a848; color: #2c1e16; width: 100%; padding: 12px;" onclick="ajouterAuPanier()">
                        + Ajouter cet article à ma commande
                    </button>
                </div>

                <div class="panier-box">
                    <h3 style="font-family: 'Playfair Display', serif; color: #5c1926; margin-bottom: 10px;">🛒 Votre Commande</h3>
                    <div id="listePanier">
                        <p style="color: #8c786a; font-size: 14px;">Aucun article ajouté.</p>
                    </div>

                    <div id="hiddenInputsContainer"></div>

                    <div class="total-banner">
                        <span>Total à payer :</span>
                        <span id="totalAffiche">0.00 DH</span>
                    </div>

                    <button type="submit" class="btn" style="width: 100%; padding: 14px; font-size: 15px;" onclick="return verifierAvantEnvoi()">
                        Confirmer ma commande
                    </button>
                </div>

            </div>
        </form>
    </main>

    <script src="${pageContext.request.contextPath}/js/commande.js?v=3"></script>
    <%@ include file="/WEB-INF/fragments/footer.jsp" %>
</body>
</html>
