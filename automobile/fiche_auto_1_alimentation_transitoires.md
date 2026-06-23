# Fiche A1 : Transitoires & Normes ISO (Réseau de bord 12V/24V)

## 1. Concepts Vitaux
*   **Environnement transitoire (ISO 7637-2) :** Parasites rapides de forte tension générés par les commutations de charges inductives sur le faisceau électrique du véhicule.
*   **Délestage de charge (Load Dump - ISO 16750-2 Pulse 5) :** Surtension de forte énergie et de longue durée (jusqu'à $400\text{ ms}$) survenant lors de la déconnexion accidentelle de la batterie alors que l'alternateur est en train de débiter du courant.
*   **Démarrage à froid (Cold Crank) :** Chute sévère et rapide de la tension de batterie (jusqu'à $3\text{ V}$ pendant quelques millisecondes) provoquée par l'appel de courant du démarreur électrique, exigeant le maintien du fonctionnement de l'électronique de bord.

## 2. Équations de Dimensionnement
*   **Puissance crête dissipable par une diode TVS (Transient Voltage Suppressor, diode d'écrêtage transitoire) :**
    $$P_{\text{pk}} = V_{\text{clamp}} \cdot I_{\text{pp}}$$
*   **Énergie absorbée par une diode TVS lors d'un Load Dump (impulsion Pulse 5a) :**
    $$E \approx \int_{0}^{t_d} V_{\text{clamp}} \cdot I(t) \, dt \approx V_{\text{clamp}} \cdot \left(\frac{V_{\text{pulse}} - V_{\text{clamp}}}{R_i}\right) \cdot t_d$$
*   **Chute de tension minimale d'une protection active contre l'inversion de polarité à MOSFET canal P (PMOS) :**
    $$V_{\text{drop}} = R_{ds(\text{on})} \cdot I_{\text{load}}$$

*Unités et définitions :*
* $P_{\text{pk}}$ : Puissance crête instantanée absorbée par la diode TVS en Watts ($\text{W}$)
* $V_{\text{clamp}}$ : Tension d'écrêtage maximale de la diode TVS en Volts ($\text{V}$)
* $I_{\text{pp}}$ : Courant crête d'impulsion traversant la diode en Ampères ($\text{A}$)
* $E$ : Énergie totale dissipée sous forme de chaleur en Joules ($\text{J}$)
* $V_{\text{pulse}}$ : Tension de crête de l'impulsion générée par l'alternateur en Volts ($\text{V}$)
* $R_i$ : Impédance interne de source de l'alternateur en Ohms ($\Omega$)
* $t_d$ : Durée nominale de l'impulsion (temps de décomposition à 10%) en secondes ($\text{s}$)
* $V_{\text{drop}}$ : Tension de déchet aux bornes de la protection en Volts ($\text{V}$)
* $R_{ds(\text{on})}$ : Résistance à l'état passant du PMOS en Ohms ($\Omega$)
* $I_{\text{load}}$ : Courant de charge consommé par l'unité de commande électronique en Ampères ($\text{A}$)

## 3. Règles Métiers & Ordres de Grandeur
*   **Tension de service TVS ($V_{\text{rwm}}$) :** Pour un réseau de bord $12\text{ V}$, choisir une diode TVS présentant une tension de blocage inverse $V_{\text{rwm}}$ (Reverse Stand-Off Voltage) de $24\text{ V}$ à $26\text{ V}$ pour interdire sa conduction lors des phases de démarrage assisté par double batterie externe ("Jump Start" à $24\text{ V}$).
*   **Load Dump non réprimé (Pulse 5a) :** Tension d'impulsion de $79\text{ V}$ à $101\text{ V}$ sous une impédance de source très faible $R_i = 0.5\ \Omega$ à $4\ \Omega$, sur une durée $t_d = 40\text{ ms}$ à $400\text{ ms}$. Exige une protection physique dédiée (diode TVS de puissance de type *SM5S* ou *SM8S* capable d'absorber plusieurs kilowatts crête).
*   **Protection inversion de polarité :** Remplacer les diodes Schottky classiques (qui dissipent $P = 0.4\text{ V} \cdot I_{\text{load}}$) par un transistor PMOS câblé en inverse (qui dissipe $P = R_{ds(\text{on})} \cdot I_{\text{load}}^2$) dès que le courant permanent dépasse $2\text{ A}$ afin de supprimer l'échauffement thermique du boîtier.
*   **Cold Crank (Maintien de tension) :** Placer un convertisseur Buck-Boost (convertisseur abaisseur-élévateur de tension) en entrée des calculateurs devant rester opérationnels au démarrage, ou dimensionner un réservoir capacitif d'alimentation local (condensateur chimique ou supercondensateur) calculé par :
    $$C_{\text{hold}} \ge \frac{I_{\text{load}} \cdot \Delta t}{V_{\text{in\_min}} - V_{\text{dropout}}}$$
    *(où $\Delta t$ est la durée de la chute de tension au démarrage, $V_{\text{in\_min}}$ la tension minimale au démarrage, et $V_{\text{dropout}}$ le seuil de reset du calculateur).*

## 4. Tableau Comparatif des Impulsions de Test ISO 7637-2 (Réseau 12V)
| Impulsion | Cause physique | Amplitude $V_{\text{pulse}}$ | Durée $t_d$ | Impédance $R_i$ | Criticité pour le concepteur |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Pulse 1** | Déconnexion d'une charge inductive (coupure alimentation) | $-100\text{ V} \text{ à } -150\text{ V}$ | $2\text{ ms}$ | $10\ \Omega$ | Sévère (polarité négative, détruit les circuits intégrés d'entrée non protégés) |
| **Pulse 2a** | Interruption de courant dans une charge câblée en parallèle | $+37\text{ V} \text{ à } +112\text{ V}$ | $0.05\text{ ms}$ | $2\ \Omega$ | Modérée (énergie faible, facilement filtrée par condensateur) |
| **Pulse 3a** | Commutation rapide de charges (parasites RF transitoires) | $-150\text{ V} \text{ à } -220\text{ V}$ | $0.1\ \mu\text{s}$ | $50\ \Omega$ | Élevée en haute fréquence (nécessite un bon filtrage capacitif d'entrée et plan de masse) |
| **Pulse 3b** | Commutation rapide de charges (parasites RF transitoires) | $+75\text{ V} \text{ à } +150\text{ V}$ | $0.1\ \mu\text{s}$ | $50\ \Omega$ | Élevée en haute fréquence (nécessite un bon filtrage capacitif d'entrée et plan de masse) |
| **Pulse 5a** | Load Dump non réprimé (déconnexion batterie en charge) | $+79\text{ V} \text{ à } +101\text{ V}$ | $40 - 400\text{ ms}$ | $0.5 - 4\ \Omega$ | **Maximale** (énergie thermique très élevée, détruit instantanément les diodes TVS sous-dimensionnées) |
| **Pulse 5b** | Load Dump réprimé (alternateur intégrant des diodes d'écrêtage) | $+35\text{ V}$ | $40 - 400\text{ ms}$ | $0.5 - 4\ \Omega$ | Modérée (la tension est limitée par l'alternateur, plus facile à filtrer) |
