# Hub de Révision Fondamental (Index)

Ce hub regroupe les fiches techniques d'antisèches synthétiques et directes pour la conception en génie électrique, systèmes embarqués et traitement du signal.

## Fiches Thématiques

### 1. [Analogique & Puissance](mega_fiche_1_analogique_puissance.md)
*   **AOP :** Régimes de fonctionnement, calculs d'erreurs (offset, polarisation), bande passante boucle fermée et Slew-Rate.
*   **Transistors :** Saturation bipolaire (BJT), pertes de commutation/conduction des MOSFETs, commande de grille, diodes de protection et tableau comparatif des technologies.
*   **Filtrage :** Fréquence de coupure RC/LC/Pi/RLC, facteur de qualité $Q$, déclassement DC bias des condensateurs MLCC et amortissement de résonance LC (Snubbers).
*   **Conversion DC/DC :** Thermique des régulateurs linéaires LDO, calcul des rapports cycliques Buck/Boost et dimensionnement d'inductance.

### 2. [Numérique & Embarqué](mega_fiche_2_numerique_embarque.md)
*   **Architectures :** Harvard vs Von Neumann, gestion des interruptions (latence), Direct Memory Access (DMA) et règles d'implémentation de Watchdogs.
*   **Mémoire :** Caractéristiques SRAM/Flash/EEPROM, états d'attente (Wait States) et marge de pile (Stack).
*   **E/S & Convertisseurs :** GPIO Push-Pull vs Open-Drain, résolutions d'ADC (SAR vs Flash vs Sigma-Delta), rapport signal/bruit (SNR) et temps d'échantillonnage minimal.
*   **Protocoles :** Débit utile UART, calculs de résistances de tirage I2C (Pull-up min/max), intégrité du bus SPI rapide et terminaison de bus différentiel CAN.

### 3. [Signal & Automatique](mega_fiche_3_signal_automatique.md)
*   **Signal :** Critère d'échantillonnage de Shannon-Nyquist, résolution de FFT, transformée en Z et fenêtrage temporel (Hamming, Hanning).
*   **Filtres Numériques :** structures FIR vs IIR, conditions de stabilité, transformation bilinéaire de Tustin et erreurs de quantification.
*   **Automatique :** Fonctions de transfert (FTBF/FTBO), temps de réponse à 5%, calcul du premier dépassement relatif et marges de stabilité (phase, gain).
*   **Régulation :** Correcteurs PID parallèles, discrétisation d'intégrateurs/dérivés (Euler, filtrage), anti-windup et règles métiers d'échantillonnage de régulation.

### 4. [Lignes de transmission & CEM](mega_fiche_4_lignes_transmission_cem.md)
*   **Lignes de transmission :** Critère de ligne longue, calcul de l'impédance caractéristique $Z_0$, coefficients de réflexion $\Gamma$, TOS/VSWR, vitesses de propagation et adaptations d'impédances.
*   **Couplages :** Diaphonie capacitive ($\frac{dV}{dt}$) et inductive ($\frac{dI}{dt}$), gestion du courant de retour et règle d'espacement des pistes (3W).
*   **CEM :** Courants de Mode Commun (MC) vs Mode Différentiel (MD), rayonnement électromagnétique associé, filtres CEM d'entrée et découplage HF local.
*   **Blindages & Protections :** Épaisseur de peau de blindage, protection contre les impulsions ESD (diodes TVS), dissipation d'alimentation par perles de ferrite et raccordements.
