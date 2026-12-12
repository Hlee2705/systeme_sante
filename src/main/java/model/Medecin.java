package model;

import java.sql.Timestamp;

public class Medecin {

    private int id;
    private String nom;
    private String prenom;
    private String specialite;
    private Utilisateur utilisateur;
    private Timestamp dateCreation;

    public Medecin() {
    }

    public Medecin(String nom, String prenom, String specialite,
                   Utilisateur utilisateur) {
        this.nom = nom;
        this.prenom = prenom;
        this.specialite = specialite;
        this.utilisateur = utilisateur;
    }

    public Medecin(int id, String nom, String prenom, String specialite,
                   Utilisateur utilisateur, Timestamp dateCreation) {
        this.id = id;
        this.nom = nom;
        this.prenom = prenom;
        this.specialite = specialite;
        this.utilisateur = utilisateur;
        this.dateCreation = dateCreation;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getNom() {
        return nom;
    }

    public void setNom(String nom) {
        this.nom = nom;
    }

    public String getPrenom() {
        return prenom;
    }

    public void setPrenom(String prenom) {
        this.prenom = prenom;
    }

    public String getSpecialite() {
        return specialite;
    }

    public void setSpecialite(String specialite) {
        this.specialite = specialite;
    }

    public Utilisateur getUtilisateur() {
        return utilisateur;
    }

    public void setUtilisateur(Utilisateur utilisateur) {
        this.utilisateur = utilisateur;
    }

    public Timestamp getDateCreation() {
        return dateCreation;
    }

    public void setDateCreation(Timestamp dateCreation) {
        this.dateCreation = dateCreation;
    }
}