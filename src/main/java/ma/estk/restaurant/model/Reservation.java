package ma.estk.restaurant.model;

public class Reservation {
    private int idReservation;
    private String nomClient;
    private String telephone;
    private String dateReservation;
    private String heureReservation;
    private int nbPersonnes;
    private String statut;

    public Reservation() {
    }

    public int getIdReservation() { return idReservation; }
    public void setIdReservation(int idReservation) { this.idReservation = idReservation; }

    public String getNomClient() { return nomClient; }
    public void setNomClient(String nomClient) { this.nomClient = nomClient; }

    public String getTelephone() { return telephone; }
    public void setTelephone(String telephone) { this.telephone = telephone; }

    public String getDateReservation() { return dateReservation; }
    public void setDateReservation(String dateReservation) { this.dateReservation = dateReservation; }

    public String getHeureReservation() { return heureReservation; }
    public void setHeureReservation(String heureReservation) { this.heureReservation = heureReservation; }

    public int getNbPersonnes() { return nbPersonnes; }
    public void setNbPersonnes(int nbPersonnes) { this.nbPersonnes = nbPersonnes; }

    public String getStatut() { return statut; }
    public void setStatut(String statut) { this.statut = statut; }
}
