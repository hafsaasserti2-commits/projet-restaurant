<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<footer style="background: linear-gradient(135deg, #3d0f18 0%, #5c1926 100%); color: #f8f4ef; padding: 36px 20px 20px; margin-top: 50px; border-top: 4px solid #e3a848;">
    <div style="max-width: 1200px; margin: 0 auto; display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)); gap: 24px; text-align: left; padding-bottom: 24px; border-bottom: 1px solid rgba(255,255,255,0.15);">
        
        <div>
            <div style="display:flex; align-items:center; gap:12px; margin-bottom:10px;">
                <img src="${pageContext.request.contextPath}/images/logo.png" alt="Logo" style="width:48px; height:48px; border-radius:50%; border:2px solid #e3a848; object-fit:cover;">
                <h3 style="font-family:'Playfair Display', serif; color:#e3a848; font-size:20px;">D.H.F Restaurant</h3>
            </div>
            <p style="font-size:13px; color:#f2e4e7; line-height:1.6;">
                L'excellence culinaire marocaine et internationale. Sur place ou en livraison rapide à domicile.
            </p>
        </div>

        <div>
            <h4 style="color:#e3a848; margin-bottom:10px; font-size:15px;">Navigation</h4>
            <ul style="list-style:none; font-size:13.5px; line-height:2; padding:0;">
                <li><a href="${pageContext.request.contextPath}/accueil" style="color:#f8f4ef; text-decoration:none;">Accueil</a></li>
                <li><a href="${pageContext.request.contextPath}/plats" style="color:#f8f4ef; text-decoration:none;">La Carte (Menu)</a></li>
                <li><a href="${pageContext.request.contextPath}/commandes?action=new" style="color:#f8f4ef; text-decoration:none;">Commander en ligne</a></li>
                <li><a href="${pageContext.request.contextPath}/reservations" style="color:#f8f4ef; text-decoration:none;">Réserver une table</a></li>
                <li><a href="${pageContext.request.contextPath}/avis" style="color:#f8f4ef; text-decoration:none;">Avis Clients</a></li>
            </ul>
        </div>

        <div>
            <h4 style="color:#e3a848; margin-bottom:10px; font-size:15px;">Contact & Horaires</h4>
            <p style="font-size:13.5px; color:#f2e4e7; line-height:1.8;">
                📍 Avenue Mohammed V, Khénifra<br>
                🕒 Tous les jours : 11h00 - 23h30<br>
                📞 06 08 30 85 96
            </p>
        </div>

    </div>
    <p style="margin-top: 18px; font-size: 12.5px; color: #e3a848; text-align: center;">
        &copy; 2026 D.H.F Restaurant — Tous droits réservés.
    </p>
</footer>

<!-- زر واتساب + سهم الصعود + سهم النزول -->
<div class="no-print" style="position: fixed; bottom: 22px; right: 22px; display: flex; flex-direction: column; gap: 10px; z-index: 999;">
    <a href="https://whatsapp.com" target="_blank" title="Contactez-nous sur WhatsApp (0608308596)"
       style="width: 48px; height: 48px; border-radius: 50%; background: #25D366; color: #fff; display: flex; align-items: center; justify-content: center; text-decoration: none; box-shadow: 0 4px 14px rgba(0,0,0,0.28);">
        <svg viewBox="0 0 32 32" width="26" height="26" fill="#ffffff">
            <path d="M16 3C8.83 3 3 8.83 3 16c0 2.29.6 4.52 1.74 6.49L3 29l6.69-1.75A12.94 12.94 0 0 0 16 29c7.17 0 13-5.83 13-13S23.17 3 16 3zm0 23.6c-2.02 0-4-.54-5.73-1.57l-.41-.24-3.97 1.04 1.06-3.87-.27-.43A10.56 10.56 0 0 1 5.4 16C5.4 10.16 10.16 5.4 16 5.4S26.6 10.16 26.6 16 21.84 26.6 16 26.6zm5.82-7.92c-.32-.16-1.89-.93-2.18-1.04-.29-.11-.5-.16-.72.16-.21.32-.82 1.04-1.01 1.25-.19.21-.37.24-.69.08-.32-.16-1.35-.5-2.57-1.59-.95-.85-1.59-1.89-1.78-2.21-.19-.32-.02-.49.14-.65.14-.14.32-.37.48-.56.16-.19.21-.32.32-.53.11-.21.05-.4-.03-.56-.08-.16-.72-1.73-.98-2.37-.26-.62-.52-.54-.72-.55h-.61c-.21 0-.56.08-.85.4-.29.32-1.12 1.09-1.12 2.66s1.15 3.09 1.31 3.3c.16.21 2.26 3.45 5.47 4.84.76.33 1.36.53 1.82.67.77.24 1.46.21 2.01.13.61-.09 1.89-.77 2.15-1.52.27-.75.27-1.39.19-1.52-.08-.13-.29-.21-.61-.37z"/>
        </svg>
    </a>
    <button type="button" onclick="window.scrollTo({top: 0, behavior: 'smooth'})" title="Haut de page"
            style="width: 48px; height: 48px; border-radius: 50%; background: #e3a848; color: #2c1e16; border: none; font-size: 20px; font-weight: bold; cursor: pointer; box-shadow: 0 4px 14px rgba(0,0,0,0.28);">
        ↑
    </button>
    <button type="button" onclick="window.scrollTo({top: document.body.scrollHeight, behavior: 'smooth'})" title="Bas de page"
            style="width: 48px; height: 48px; border-radius: 50%; background: #5c1926; color: #e3a848; border: 2px solid #e3a848; font-size: 20px; font-weight: bold; cursor: pointer; box-shadow: 0 4px 14px rgba(0,0,0,0.28);">
        ↓
    </button>
</div>
