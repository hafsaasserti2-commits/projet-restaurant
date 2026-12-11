package ma.estk.restaurant.model;

import java.sql.Timestamp;

public class Commande {
    private int idCommande;
    private Timestamp dateCommande;
    private String statut;
    private double total;
    private Integer idTable;
    private int numeroTable;
    private String typeCommande;
    private String clientNom;
    private String clientTel;
    private String clientAdresse;

    public Commande() {
    }

    public int getIdCommande() { return idCommande; }
    public void setIdCommande(int idCommande) { this.idCommande = idCommande; }

    public Timestamp getDateCommande() { return dateCommande; }
    public void setDateCommande(Timestamp dateCommande) { this.dateCommande = dateCommande; }

    public String getStatut() { return statut; }
    public void setStatut(String statut) { this.statut = statut; }

    public double getTotal() { return total; }
    public void setTotal(double total) { this.total = total; }

    public Integer getIdTable() { return idTable; }
    public void setIdTable(Integer idTable) { this.idTable = idTable; }

    public int getNumeroTable() { return numeroTable; }
    public void setNumeroTable(int numeroTable) { this.numeroTable = numeroTable; }

    public String getTypeCommande() { return typeCommande; }
    public void setTypeCommande(String typeCommande) { this.typeCommande = typeCommande; }

    public String getClientNom() { return clientNom; }
    public void setClientNom(String clientNom) { this.clientNom = clientNom; }

    public String getClientTel() { return clientTel; }
    public void setClientTel(String clientTel) { this.clientTel = clientTel; }

    public String getClientAdresse() { return clientAdresse; }
    public void setClientAdresse(String clientAdresse) { this.clientAdresse = clientAdresse; }
}
