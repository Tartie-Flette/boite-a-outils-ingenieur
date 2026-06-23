# Hub de Révision Fondamental (Index)

Ce hub regroupe les fiches techniques d'antisèches synthétiques et directes pour la conception en génie électrique, systèmes embarqués et traitement du signal.

## ⚡ 1. Général (CPGE & Fondations)

### [Analogique & Puissance](general/mega_fiche_1_analogique_puissance.md)
*   **AOP :** Régimes de fonctionnement, calculs d'erreurs (offset, polarisation), bande passante boucle fermée et Slew-Rate.
*   **Transistors :** Saturation bipolaire (BJT), pertes de commutation/conduction des MOSFETs, commande de grille, diodes de protection et tableau comparatif des technologies.
*   **Filtrage :** Fréquence de coupure RC/LC/Pi/RLC, facteur de qualité $Q$, déclassement DC bias des condensateurs MLCC et amortissement de résonance LC (Snubbers).
*   **Conversion DC/DC :** Thermique des régulateurs linéaires LDO, calcul des rapports cycliques Buck/Boost et dimensionnement d'inductance.

### [Numérique & Embarqué](general/mega_fiche_2_numerique_embarque.md)
*   **Architectures :** Harvard vs Von Neumann, gestion des interruptions (latence), Direct Memory Access (DMA) et règles d'implémentation de Watchdogs.
*   **Mémoire :** Caractéristiques SRAM/Flash/EEPROM, états d'attente (Wait States) et marge de pile (Stack).
*   **E/S & Convertisseurs :** GPIO Push-Pull vs Open-Drain, résolutions d'ADC (SAR vs Flash vs Sigma-Delta), rapport signal/bruit (SNR) et temps d'échantillonnage minimal.
*   **Protocoles :** Débit utile UART, calculs de résistances de tirage I2C (Pull-up min/max), intégrité du bus SPI rapide et terminaison de bus différentiel CAN.

### [Signal & Automatique](general/mega_fiche_3_signal_automatique.md)
*   **Signal :** Critère d'échantillonnage de Shannon-Nyquist, résolution de FFT, transformée en Z et fenêtrage temporel (Hamming, Hanning).
*   **Filtres Numériques :** structures FIR vs IIR, conditions de stabilité, transformation bilinéaire de Tustin et erreurs de quantification.
*   **Automatique :** Fonctions de transfert (FTBF/FTBO), temps de réponse à 5%, calcul du premier dépassement relatif et marges de stabilité (phase, gain).
*   **Régulation :** Correcteurs PID parallèles, discrétisation d'intégrateurs/dérivés (Euler, filtrage), anti-windup et règles métiers d'échantillonnage de régulation.

### [Lignes de transmission & CEM](general/mega_fiche_4_lignes_transmission_cem.md)
*   **Lignes de transmission :** Critère de ligne longue, calcul de l'impédance caractéristique $Z_0$, coefficients de réflexion $\Gamma$, TOS/VSWR, vitesses de propagation et adaptations d'impédances.
*   **Couplages :** Diaphonie capacitive ($\frac{dV}{dt}$) et inductive ($\frac{dI}{dt}$), gestion du courant de retour et règle d'espacement des pistes (3W).
*   **CEM :** Courants de Mode Commun (MC) vs Mode Différentiel (MD), rayonnement électromagnétique associé, filtres CEM d'entrée et découplage HF local.
*   **Blindages & Protections :** Épaisseur de peau de blindage, protection contre les impulsions ESD (diodes TVS), dissipation d'alimentation par perles de ferrite et raccordements.

---

## 🚗 2. Automobile (Métiers & Appliqué)

### [Fiche A1 : Transitoires & Normes ISO](automobile/fiche_auto_1_alimentation_transitoires.md)
*   **Transitoires d'alimentation :** Impulsions de test ISO 7637-2 (surtensions de commutation 1, 2a, 3a, 3b) et protections associées.
*   **Norme ISO 16750-2 :** Chute de démarrage (*Cold Crank*) et surtension de déconnexion de batterie (*Load Dump* 5a/5b).
*   **Protections d'entrée :** Filtrage Pi, écrêtage par varistance/TVS et protection active/passive d'inversion de polarité.

### [Fiche A2 : Bus CAN, CAN-FD & LIN](automobile/fiche_auto_2_bus_communication.md)
*   **Couches physiques :** Signal différentiel CAN, ligne unique LIN $12\text{ V}$, transceiver, impédance caractéristique différentielle de $120\ \Omega$.
*   **Terminaisons :** Adaptation de ligne, terminaison Split pour filtrage CEM (R-C-R).
*   **Vitesse et contraintes :** Débits de transfert (max $5\text{ Mbps}$ en CAN-FD), capacité parasite de protection ESD, configuration maître/esclaves LIN.

### [Fiche A3 : Sécurité Fonctionnelle (ISO 26262)](automobile/fiche_auto_3_securite_fonctionnelle.md)
*   **Détermination ASIL :** Évaluation des critères de Gravité (S), Exposition (E) et Contrôlabilité (C).
*   **Métriques de défaillances aléatoires :** Calculs SPFM (point unique), LFM (latentes), PMHF (probabilité horaire) et fiabilité en unité FIT.
*   **Architectures matérielles :** Diagnostic par cœurs en Lockstep, mémoires RAM ECC, PMIC de contrôle de fenêtres OV/UV et Watchdog actif.

### [Fiche A4 : Diagnostic (UDS & OBD-II)](automobile/fiche_auto_4_protocoles_diagnostic.md)
*   **Services UDS :** Identifiants DID, RDBI (`0x22`), WDBI (`0x2E`), interrogation DTC (`0x19`), Security Access (`0x27`).
*   **Structure de trame :** Structure de code défaut DTC (domaine, type, sous-système), couche de transport ISO-TP.
*   **Gestion temporelle :** Timeouts P2/P2*, réponse négative transitoire NRC `0x78` (Response Pending), adressage physique vs fonctionnel.
