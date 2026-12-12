package model;

import java.sql.Timestamp;

public class Utilisateur {
    private int id;
    private String email;
    private String mdp;
    private Role role;
    private boolean actif;
    private Timestamp date_creation;

    public Utilisateur(int id, String email, String mdp, Role role, boolean actif, Timestamp date_creation) {
        this.id = id;
        this.email = email;
        this.mdp = mdp;
        this.role = role;
        this.actif = actif;
        this.date_creation = date_creation;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getMdp() {
        return mdp;
    }

    public void setMdp(String mdp) {
        this.mdp = mdp;
    }

    public Role getRole() {
        return role;
    }

    public void setRole(Role role) {
        this.role = role;
    }

    public boolean isActif() {
        return actif;
    }

    public void setActif(boolean actif) {
        this.actif = actif;
    }

    public Timestamp getDate_creation() {
        return date_creation;
    }

    public void setDate_creation(Timestamp date_creation) {
        this.date_creation = date_creation;
    }

}
