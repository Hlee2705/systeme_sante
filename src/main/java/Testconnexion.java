import java.sql.Connection;

import config.DatabaseConnection;

public class Testconnexion {
    public static void main(String[] args) {
        try (Connection connexion = DatabaseConnection.getConnection()){
            if (connexion != null && !connexion.isClosed()){
                System.out.println("Connexion PostgreSQL reussie");
                System.out.println("Base de donnes : " + connexion.getCatalog());
            }
        } catch (Exception e) {
            // TODO: handle exception
            System.out.println("Echec de la connexion PostgreSQL");
            e.printStackTrace();
        }
    }
}
