# Systeme de santé 

- antecedent medical 
- systeme permettant à un medecin de prescrire examen, faire un ordonnance, etc 
- interaction :
    - on a la base 
    - utiliser le framework

- donner un identifiant unique aux patients : (avancé)
    - identifiant + qr code associé  
    - qr code : 
        - phrase codé -> qr code
        - ou url 
        - mande amina url de mi passer en parametre le identifiant 
        - voa mi scan am telephone de lasa amina url ray : php pas java (url)
        - url php appelle web service dans java => donne moi l'information à propos de cette personne 
        - entrée via la plateforme java : scanner le qr code, ou saisir l'identité
        - dans la plateform java : 
            - scanner qr code, saisir l'identifiant 

    - quand la personne saisi les symptomes :
        - creer modele de prediction 
        - selon symptomes -> demander modele => dignostic : symptomes et informations de base 
        - orientation

- gestion patient :
    - crud patient 
    - etat civil, identifiant unique par le systeme 
    - architecture microservice
    - manana monolitique ray
    - protege 
    - misy role : 3 au minimum: anonyme, patient, medecin
    - misy login et mdp 
    - login associé à un role : profil: medecin et patient 
    - creer crud patient 
    - mvc 

- microservice
    