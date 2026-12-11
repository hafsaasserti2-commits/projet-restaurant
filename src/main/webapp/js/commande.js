var panier = [];

function choisirMode(mode) {
    document.getElementById('type_commande').value = mode;
    var blocLiv = document.getElementById('blocLivraison');
    var blocTab = document.getElementById('blocSurPlace');
    var btnLiv = document.getElementById('btnLivraison');
    var btnTab = document.getElementById('btnSurPlace');

    if (mode === 'LIVRAISON') {
        blocLiv.style.display = 'block';
        blocTab.style.display = 'none';
        btnLiv.classList.add('active');
        btnTab.classList.remove('active');
        document.getElementById('client_nom').required = true;
        document.getElementById('client_tel').required = true;
        document.getElementById('client_adresse').required = true;
        document.getElementById('id_table').required = false;
    } else {
        blocLiv.style.display = 'none';
        blocTab.style.display = 'block';
        btnTab.classList.add('active');
        btnLiv.classList.remove('active');
        document.getElementById('client_nom').required = false;
        document.getElementById('client_tel').required = false;
        document.getElementById('client_adresse').required = false;
        document.getElementById('id_table').required = true;
    }
}

function afficherOptions() {
    var select = document.getElementById('plat');
    var option = select.options[select.selectedIndex];
    var cat = option.getAttribute('data-cat') || '';
    var nom = (option.getAttribute('data-nom') || '').toLowerCase();
    var zone = document.getElementById('zonePersonnalisation');
    var container = document.getElementById('listeCheckboxes');
    var titre = document.getElementById('titreOptions');

    if (!cat) {
        zone.style.display = 'none';
        return;
    }

    var choix = [];
    if ((nom.indexOf('th') !== -1 && nom.indexOf('menthe') !== -1) || nom.indexOf('caf') !== -1) {
        titre.innerText = "Pr\u00e9paration de votre boisson chaude :";
        choix = ["Sans sucre", "Peu sucr\u00e9", "Bien sucr\u00e9", "Avec menthe fra\u00eeche", "Sans menthe"];
    } else if (cat === 'Boisson') {
        titre.innerText = "Pr\u00e9f\u00e9rences boisson :";
        choix = ["Sans sucre ajout\u00e9", "Bien glac\u00e9", "Temp\u00e9rature ambiante", "Avec citron"];
    } else if (nom.indexOf('pizza') !== -1) {
        titre.innerText = "Ingr\u00e9dients de votre Pizza :";
        choix = ["Suppl\u00e9ment fromage", "Sans olives", "Sans oignons", "Avec sauce piquante", "P\u00e2te bien dor\u00e9e"];
    } else if (cat === 'Snack') {
        titre.innerText = "Personnalisez votre Sandwich / Tacos / Burger :";
        choix = ["Suppl\u00e9ment fromage", "Sans olives", "Sans oignons", "Sans tomates", "Avec sauce piquante", "Sans sauce"];
    } else if (cat === 'Dessert') {
        titre.innerText = "Pr\u00e9f\u00e9rences Dessert :";
        choix = ["Sans sucre glace", "Suppl\u00e9ment chocolat / miel", "Sans amandes", "Ti\u00e8de"];
    } else {
        titre.innerText = "Pr\u00e9f\u00e9rences de pr\u00e9paration :";
        choix = ["Sans sel", "Peu \u00e9pic\u00e9", "Bien \u00e9pic\u00e9 / Harissa", "Pain suppl\u00e9mentaire", "Sans oignons"];
    }

    container.innerHTML = "";
    for (var i = 0; i < choix.length; i++) {
        var lbl = document.createElement('label');
        lbl.style.display = "flex";
        lbl.style.alignItems = "center";
        lbl.style.gap = "8px";
        lbl.style.fontSize = "13.5px";
        lbl.style.cursor = "pointer";

        var inp = document.createElement('input');
        inp.type = 'checkbox';
        inp.name = 'options';
        inp.value = choix[i];
        inp.style.width = "16px";
        inp.style.height = "16px";
        inp.style.margin = "0";

        var sp = document.createElement('span');
        sp.textContent = choix[i];

        lbl.appendChild(inp);
        lbl.appendChild(sp);
        container.appendChild(lbl);
    }
    zone.style.display = 'block';
}

function ajouterAuPanier() {
    var select = document.getElementById('plat');
    var option = select.options[select.selectedIndex];
    var idPlat = select.value;

    if (!idPlat) {
        alert("Veuillez d'abord s\u00e9lectionner un plat ou une boisson.");
        return;
    }

    var nom = option.getAttribute('data-nom');
    var prix = parseFloat(option.getAttribute('data-prix'));
    var qte = parseInt(document.getElementById('quantite').value) || 1;

    var checkboxes = document.querySelectorAll('#listeCheckboxes input[type="checkbox"]:checked');
    var opts = [];
    for (var i = 0; i < checkboxes.length; i++) {
        opts.push(checkboxes[i].value);
    }
    var note = document.getElementById('note_libre').value.trim();
    if (note) {
        opts.push(note);
    }
    var remarques = opts.length > 0 ? opts.join(", ") : "Standard";

    panier.push({
        idPlat: idPlat,
        nom: nom,
        prix: prix,
        quantite: qte,
        remarques: remarques
    });

    select.selectedIndex = 0;
    document.getElementById('quantite').value = 1;
    document.getElementById('note_libre').value = "";
    document.getElementById('zonePersonnalisation').style.display = 'none';

    actualiserAffichagePanier();
}

function supprimerDuPanier(index) {
    panier.splice(index, 1);
    actualiserAffichagePanier();
}

function actualiserAffichagePanier() {
    var listeDiv = document.getElementById('listePanier');
    var hiddenDiv = document.getElementById('hiddenInputsContainer');
    var totalSpan = document.getElementById('totalAffiche');

    listeDiv.innerHTML = "";
    hiddenDiv.innerHTML = "";
    var total = 0;

    if (panier.length === 0) {
        var pVide = document.createElement('p');
        pVide.style.color = "#8c786a";
        pVide.style.fontSize = "14px";
        pVide.textContent = "Aucun article ajout\u00e9.";
        listeDiv.appendChild(pVide);
        totalSpan.textContent = "0.00 DH";
        return;
    }

    for (var i = 0; i < panier.length; i++) {
        var item = panier[i];
        var sousTotal = item.prix * item.quantite;
        total += sousTotal;

        var row = document.createElement('div');
        row.style.borderBottom = "1px solid #f0e8df";
        row.style.padding = "10px 0";
        row.style.display = "flex";
        row.style.justifyContent = "space-between";
        row.style.alignItems = "center";

        var left = document.createElement('div');
        var title = document.createElement('strong');
        title.textContent = item.quantite + "x " + item.nom;
        var br = document.createElement('br');
        var rem = document.createElement('small');
        rem.style.color = "#5c1926";
        rem.textContent = item.remarques;
        left.appendChild(title);
        left.appendChild(br);
        left.appendChild(rem);

        var right = document.createElement('div');
        right.style.textAlign = "right";
        var price = document.createElement('strong');
        price.textContent = sousTotal.toFixed(2) + " DH";
        var br2 = document.createElement('br');
        var delBtn = document.createElement('button');
        delBtn.type = "button";
        delBtn.textContent = "Retirer";
        delBtn.style.background = "none";
        delBtn.style.border = "none";
        delBtn.style.color = "#b83b3b";
        delBtn.style.cursor = "pointer";
        delBtn.style.fontSize = "12px";
        delBtn.setAttribute('data-idx', i);
        delBtn.onclick = function() {
            supprimerDuPanier(parseInt(this.getAttribute('data-idx')));
        };
        right.appendChild(price);
        right.appendChild(br2);
        right.appendChild(delBtn);

        row.appendChild(left);
        row.appendChild(right);
        listeDiv.appendChild(row);

        var h1 = document.createElement('input');
        h1.type = 'hidden';
        h1.name = 'id_plat_item';
        h1.value = item.idPlat;

        var h2 = document.createElement('input');
        h2.type = 'hidden';
        h2.name = 'quantite_item';
        h2.value = item.quantite;

        var h3 = document.createElement('input');
        h3.type = 'hidden';
        h3.name = 'remarques_item';
        h3.value = item.remarques;

        hiddenDiv.appendChild(h1);
        hiddenDiv.appendChild(h2);
        hiddenDiv.appendChild(h3);
    }

    totalSpan.textContent = total.toFixed(2) + " DH";
}

function verifierAvantEnvoi() {
    if (panier.length === 0) {
        var select = document.getElementById('plat');
        if (!select.value) {
            alert("Veuillez ajouter au moins un article \u00e0 votre commande !");
            return false;
        }
    }
    return true;
}

window.onload = afficherOptions;
