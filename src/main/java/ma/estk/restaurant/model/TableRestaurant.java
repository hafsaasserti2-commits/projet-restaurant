
package ma.estk.restaurant.model;

public class TableRestaurant {

    private int idTable;
    private int numero;
    private int capacite;
    private String etat;

   
    public TableRestaurant() {
    }

  
    public TableRestaurant(int idTable, int numero,
                           int capacite, String etat) {
        this.idTable = idTable;
        this.numero = numero;
        this.capacite = capacite;
        this.etat = etat;
    }

    public int getIdTable() {
        return idTable;
    }

    public void setIdTable(int idTable) {
        this.idTable = idTable;
    }

    public int getNumero() {
        return numero;
    }

    public void setNumero(int numero) {
        this.numero = numero;
    }

    public int getCapacite() {
        return capacite;
    }

    public void setCapacite(int capacite) {
        this.capacite = capacite;
    }

    public String getEtat() {
        return etat;
    }

    public void setEtat(String etat) {
        this.etat = etat;
    }
}
