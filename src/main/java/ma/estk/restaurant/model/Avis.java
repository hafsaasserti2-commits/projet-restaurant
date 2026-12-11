package ma.estk.restaurant.model;

import java.sql.Timestamp;

public class Avis {
    private int idAvis;
    private String nomClient;
    private int note;
    private String commentaire;
    private Timestamp dateAvis;

    public Avis() {
    }

    public int getIdAvis() { return idAvis; }
    public void setIdAvis(int idAvis) { this.idAvis = idAvis; }

    public String getNomClient() { return nomClient; }
    public void setNomClient(String nomClient) { this.nomClient = nomClient; }

    public int getNote() { return note; }
    public void setNote(int note) { this.note = note; }

    public String getCommentaire() { return commentaire; }
    public void setCommentaire(String commentaire) { this.commentaire = commentaire; }

    public Timestamp getDateAvis() { return dateAvis; }
    public void setDateAvis(Timestamp dateAvis) { this.dateAvis = dateAvis; }
}
