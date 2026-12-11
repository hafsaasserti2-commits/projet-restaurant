<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="java.net.URLEncoder" %>
<%@ page import="ma.estk.restaurant.model.Reservation" %>
<%@ page import="ma.estk.restaurant.model.Utilisateur" %>
<%
    Utilisateur userRes = (Utilisateur) session.getAttribute("utilisateurConnecte");
    boolean isAdminRes = (userRes != null && "ADMIN".equalsIgnoreCase(userRes.getRole()));
    List<Reservation> reservations = (List<Reservation>) request.getAttribute("reservations");
    String success = request.getParameter("success");
    String smsNom = request.getParameter("nom");
    String smsTel = request.getParameter("tel");
    String smsDate = request.getParameter("date");
    String smsHeure = request.getParameter("heure");
    String smsPers = request.getParameter("pers");
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Réserver une table - D.H.F Restaurant</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=6">
    <style>
        .res-layout { display: grid; grid-template-columns: 1fr 1.3fr; gap: 24px; align-items: start; }
        .sms-phone-box {
            background: #2c1e16;
            color: #ffffff;
            border-left: 5px solid #25D366;
            border-radius: 14px;
            padding: 18px 22px;
            margin-bottom: 24px;
            box-shadow: 0 8px 22px rgba(0,0,0,0.15);
        }
        .sms-bubble {
            background: #3d2b20;
            border-radius: 10px;
            padding: 12px 16px;
            margin-top: 10px;
            font-size: 14px;
            line-height: 1.6;
            color: #f8f4ef;
        }
        @media (max-width: 850px) { .res-layout { grid-template-columns: 1fr; } }
    </style>
</head>
<body>

    <%@ include file="/WEB-INF/fragments/header.jsp" %>

    <main class="container">

        <div class="panel-header">
            <div>
                <h2>Réservation de Table en Ligne</h2>
                <p style="color:#7c685a;">Réservez votre table à l'avance chez D.H.F Restaurant</p>
            </div>
        </div>

        <!-- بطاقة محاكاة رسالة SMS المرسلة لهاتف الزبون -->
        <% if ("1".equals(success) && smsTel != null) { %>
            <div class="sms-phone-box">
                <div style="display:flex; justify-content:space-between; align-items:center;">
                    <strong style="color:#25D366; font-size:15px;">📩 SMS de confirmation envoyé au <%= smsTel %></strong>
                    <small style="color:#cbbba8;">Maintenant • D.H.F SMS</small>
                </div>
                <div class="sms-bubble">
                    Bonjour <strong><%= smsNom %></strong>, votre réservation chez <strong>D.H.F Restaurant</strong> pour <strong><%= smsPers %> personne(s)</strong> le <strong><%= smsDate %></strong> à <strong><%= smsHeure %></strong> est bien enregistrée ! À très bientôt.
                </div>
            </div>
        <% } %>

        <div class="res-layout">

            <form action="${pageContext.request.contextPath}/reservations" method="post" style="max-width: 100%;">
                <h3 style="font-family: 'Playfair Display', serif; color:#5c1926; margin-bottom:12px;">📅 Réserver une table</h3>

                <label for="nom_client">Votre Nom complet</label>
                <input type="text" id="nom_client" name="nom_client" placeholder="Ex: Salma Benali" required>

                <label for="telephone">Numéro de téléphone (pour recevoir le SMS)</label>
                <input type="tel" id="telephone" name="telephone" placeholder="Ex: 06 08 30 85 96" required>

                <label for="date_reservation">Date souhaitée</label>
                <input type="date" id="date_reservation" name="date_reservation" required>

                <label for="heure_reservation">Heure d'arrivée</label>
                <input type="time" id="heure_reservation" name="heure_reservation" required>

                <label for="nb_personnes">Nombre de personnes</label>
                <input type="number" id="nb_personnes" name="nb_personnes" min="1" max="20" value="2" required>

                <button type="submit" class="btn" style="width:100%; padding:13px;">Confirmer ma réservation</button>
            </form>

            <div>
                <% if (isAdminRes) { %>
                    <h3 style="font-family: 'Playfair Display', serif; color:#5c1926; margin-bottom:14px;">⚙️ Liste des réservations (Admin)</h3>
                    <table style="margin-top:0;">
                        <thead>
                            <tr>
                                <th>Client</th>
                                <th>Date & Heure</th>
                                <th>Pers.</th>
                                <th>Statut</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                if (reservations != null && !reservations.isEmpty()) {
                                    for (Reservation r : reservations) {
                                        boolean ok = "CONFIRMEE".equalsIgnoreCase(r.getStatut());
                                        String telClean = r.getTelephone().replaceAll("[^0-9]", "");
                                        if (telClean.startsWith("0")) telClean = "212" + telClean.substring(1);
                                        String waText = "Bonjour " + r.getNomClient() + ", votre table chez D.H.F Restaurant est CONFIRMEE pour le " + r.getDateReservation() + " a " + r.getHeureReservation() + " (" + r.getNbPersonnes() + " pers).";
                                        String waLink = "https://whatsapp.com" + telClean + "&text=" + URLEncoder.encode(waText, "UTF-8");
                            %>
                            <tr>
                                <td><strong><%= r.getNomClient() %></strong><br><small><%= r.getTelephone() %></small></td>
                                <td><%= r.getDateReservation() %> à <%= r.getHeureReservation() %></td>
                                <td><%= r.getNbPersonnes() %></td>
                                <td style="color: <%= ok ? "#2e7d67" : "#b5791c" %>; font-weight:700;"><%= r.getStatut() %></td>
                                <td style="display:flex; gap:6px; flex-wrap:wrap;">
                                    <% if (!ok) { %>
                                        <a href="${pageContext.request.contextPath}/reservations?action=confirmer&id=<%= r.getIdReservation() %>" class="btn btn-sm" style="background:#2e7d67;">Confirmer</a>
                                    <% } %>
                                    <a href="<%= waLink %>" target="_blank" class="btn btn-sm" style="background:#25D366;">📲 SMS/WA</a>
                                    <a href="${pageContext.request.contextPath}/reservations?action=delete&id=<%= r.getIdReservation() %>" class="btn btn-danger btn-sm" onclick="return confirm('Supprimer ?');">X</a>
                                </td>
                            </tr>
                            <%
                                    }
                                } else {
                            %>
                            <tr><td colspan="5">Aucune réservation enregistrée.</td></tr>
                            <% } %>
                        </tbody>
                    </table>
                <% } else { %>
                    <div class="card" style="text-align:left; padding:28px;">
                        <h3 style="font-family: 'Playfair Display', serif; color:#5c1926; font-size:22px; margin-bottom:12px;">Pourquoi réserver chez D.H.F ?</h3>
                        <p style="font-size:15px; color:#5a4a40; line-height:1.7; margin-bottom:12px;">✨ <strong>Table garantie :</strong> Évitez l'attente aux heures de pointe.</p>
                        <p style="font-size:15px; color:#5a4a40; line-height:1.7; margin-bottom:12px;">🎂 <strong>Événements & Famille :</strong> Nous préparons votre espace selon le nombre de convives.</p>
                        <p style="font-size:15px; color:#5a4a40; line-height:1.7; margin-bottom:0;">📞 <strong>Besoin d'aide ?</strong> Appelez-nous au 06 08 30 85 96.</p>
                    </div>
                <% } %>
            </div>

        </div>

    </main>

    <%@ include file="/WEB-INF/fragments/footer.jsp" %>

</body>
</html>
