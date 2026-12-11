package ma.estk.restaurant.model;

public class LigneCommande {
    private int idLigne;
    private int idCommande;
    private int idPlat;
    private String nomPlat;
    private int quantite;
    private double prixUnitaire;
    private String remarques;

    public LigneCommande() {
    }

    public int getIdLigne() { return idLigne; }
    public void setIdLigne(int idLigne) { this.idLigne = idLigne; }

    public int getIdCommande() { return idCommande; }
    public void setIdCommande(int idCommande) { this.idCommande = idCommande; }

    public int getIdPlat() { return idPlat; }
    public void setIdPlat(int idPlat) { this.idPlat = idPlat; }

    public String getNomPlat() { return nomPlat; }
    public void setNomPlat(String nomPlat) { this.nomPlat = nomPlat; }

    public int getQuantite() { return quantite; }
    public void setQuantite(int quantite) { this.quantite = quantite; }

    public double getPrixUnitaire() { return prixUnitaire; }
    public void setPrixUnitaire(double prixUnitaire) { this.prixUnitaire = prixUnitaire; }

    public String getRemarques() { return remarques; }
    public void setRemarques(String remarques) { this.remarques = remarques; }

    public double getSousTotal() { return quantite * prixUnitaire; }
}
