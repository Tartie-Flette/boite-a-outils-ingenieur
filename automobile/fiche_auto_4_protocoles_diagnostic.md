# Fiche A4 : Protocoles de Diagnostic (UDS & OBD-II)

## 1. Concepts Vitaux
*   **UDS (Unified Diagnostic Services - ISO 14229) :** Protocole client/serveur standardisé définissant les services de diagnostic (lecture de capteurs, flashage de micrologiciels, tests actionneurs) utilisés en usine et en atelier de réparation.
*   **OBD-II (On-Board Diagnostics - ISO 15031) :** Réglementation légale antipollution imposant l'accès public et standardisé aux données moteur et aux codes défauts liés aux émissions.
*   **DTC (Diagnostic Trouble Code) :** Code alphanumérique standardisé de 5 caractères identifiant précisément la nature et la localisation d'une panne dans le véhicule.

## 2. Équations de Dimensionnement
*   **Structure de décodage d'un code défaut DTC (SAE J2012 / ISO 15031-6) :**
    $$\text{DTC} = [\text{Lettre de Domaine}] \, [\text{Type de Code}] \, [\text{Sous-système}] \, [\text{Identifiant de Panne}]$$
    *   *Lettre de Domaine :* $\text{P}$ (Powertrain/Moteur), $\text{C}$ (Chassis), $\text{B}$ (Body/Carrosserie), $\text{U}$ (Network/Réseaux).
    *   *Type de Code :* $0$ (Code standardisé légal ISO), $1$ (Code spécifique constructeur).
*   **Timeout de diagnostic CAN standard (temps limites de réponse $P2$ et $P2^*$) :**
    $$P2_{\text{CAN\_server}} \le 50\text{ ms} \quad \text{et} \quad P2^*_{\text{CAN\_server}} \le 5000\text{ ms}$$
*   **Adresses d'arbitrage CAN 11 bits standardisées pour requêtes OBD-II :**
    $$\text{Requête fonctionnelle (tous les calculateurs) : } \text{ID}_{\text{CAN}} = 0x7\text{DF}$$
    $$\text{Requête physique (calculateur moteur principal) : } \text{ID}_{\text{CAN}} = 0x7\text{E}0 \quad ; \quad \text{Réponse : } \text{ID}_{\text{CAN}} = 0x7\text{E}8$$

*Unités et définitions :*
* $P2_{\text{CAN\_server}}$ : Temps maximal accordé à un calculateur (ECU) pour commencer à répondre à une requête de diagnostic en millisecondes ($\text{ms}$)
* $P2^*_{\text{CAN\_server}}$ : Temps maximal accordé après l'envoi d'une réponse intermédiaire d'attente (NRC 0x78) en millisecondes ($\text{ms}$)

## 3. Règles Métiers & Ordres de Grandeur
*   **Gestion des délais de réponse (NRC 0x78) :** Si un calculateur (ECU) nécessite un traitement long (ex : effacement d'une zone mémoire Flash prenant $2\text{ s}$), il doit impérativement retourner une réponse négative temporaire (NRC - Negative Response Code) de valeur `0x78` (Response Pending) avant la fin du délai $P2$ ($50\text{ ms}$) pour réinitialiser le chronomètre du testeur et éviter une perte de communication.
*   **Services UDS critiques de conception :**
    *   `0x22` (Read Data By Identifier) : Lecture de capteurs ou de variables internes via un identifiant DID (Data Identifier).
    *   `0x2E` (Write Data By Identifier) : Écriture de configurations dans l'EEPROM de l'ECU.
    *   `0x19` (Read DTC) : Interrogation des codes défauts actifs et historiques enregistrés dans la mémoire non-volatile de l'ECU.
    *   `0x27` (Security Access) : Déverrouillage par clé cryptographique dynamique (Seed/Key) pour autoriser les fonctions protégées (téléchargement de firmware, calibrations).

## 4. Tableau Comparatif UDS (ISO 14229) vs OBD-II (ISO 15031)
| Caractéristique | Protocole UDS | Norme OBD-II |
| :--- | :--- | :--- |
| **Objectif premier** | Outil complet de diagnostic et de programmation pour constructeurs | Contrôle antipollution réglementaire obligatoire pour l'homologation |
| **Périmètre applicatif**| Tous les calculateurs du véhicule (moteur, ABS, airbag, portes, phares) | Uniquement calculateurs impactant les émissions (Moteur, BVA) |
| **Mode d'adressage** | Adressage physique (point à point avec un ECU spécifique) | Adressage fonctionnel (requête globale diffusée à tout le bus) |
| **DTC standardisés** | Libres et spécifiques à chaque constructeur automobile | Strictement standardisés au niveau mondial (ex: raté d'allumage) |
| **Couche transport** | ISO-TP (ISO 15765-2) pour fractionner les trames $> 8$ octets | ISO-TP (ISO 15765-2) pour fractionner les trames $> 8$ octets |
