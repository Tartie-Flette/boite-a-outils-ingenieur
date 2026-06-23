<div id="top"></div>

# Fiche 2 : L'Amplificateur Opérationnel (AOP)

![Limites de l'AOP Réel](assets/02_amplificateur_operationnel.png)

## Introduction
Cette fiche présente l'amplificateur opérationnel (AOP), composant actif clé du traitement analogique des signaux. Nous étudions d'abord le modèle idéal de l'AOP (le fonctionnement en régime linéaire et saturé enseigné en classe préparatoire) et ses configurations de base, avant d'aborder ses limitations physiques réelles (offset, courants de polarisation, produit gain-bande et Slew-Rate) que l'ingénieur doit impérativement maîtriser pour garantir la précision et la stabilité dynamique de ses circuits.

## 1. Le Concept Clé (Explication Pédagogique)
L'AOP idéal possède une impédance d'entrée infinie (aucun courant ne pénètre ses entrées), une impédance de sortie nulle et un gain en boucle ouverte infini.
*   **En régime linéaire** (présence d'une boucle de rétroaction reliant la sortie à l'entrée inverseuse $-$) : l'AOP ajuste sa tension de sortie pour maintenir la tension différentielle d'entrée nulle ($V_+ = V_-$).
*   **En régime saturé** (boucle ouverte ou réaction positive vers la borne $+$) : l'AOP agit en comparateur et sa sortie bascule instantanément vers sa tension d'alimentation maximale positive ($+V_{\text{sat}}$) ou négative ($-V_{\text{sat}}$).

## 2. L'Équation Maîtresse
Pour un AOP **idéal en régime linéaire** :
$$V_+ = V_- \quad \text{et} \quad I_+ = I_- = 0\text{ A}$$

Gains théoriques des montages fondamentaux :
*   **Amplificateur non-inverseur :** $V_{\text{out}} = \left(1 + \frac{R_f}{R_g}\right) V_{\text{in}}$
*   **Amplificateur inverseur :** $V_{\text{out}} = -\frac{R_f}{R_g} V_{\text{in}}$

Prise en compte des **imperfections réelles** (statiques et dynamiques) :
$$V_{\text{err\_in}} = V_{os} + (R_p \cdot I_{b+} - R_n \cdot I_{b-}) \quad \text{et} \quad SR \ge 2\pi \cdot f \cdot V_p$$

*Unités et définitions :*
* $V_+, V_-$ : Tensions sur les entrées non-inverseuse et inverseuse en Volts ($\text{V}$)
* $I_+, I_-$ : Courants entrants dans les entrées en Ampères ($\text{A}$)
* $V_{\text{out}}, V_{\text{in}}$ : Tensions de sortie et d'entrée du montage en Volts ($\text{V}$)
* $R_f, R_g$ : Résistances de contre-réaction et de gain en Ohms ($\Omega$)
* $V_{\text{err\_in}}, V_{os}$ : Tension d'erreur totale ramenée à l'entrée et tension d'offset d'entrée en Volts ($\text{V}$)
* $I_{b+}, I_{b-}$ : Courants de polarisation d'entrée en Ampères ($\text{A}$)
* $R_p, R_n$ : Résistances équivalentes connectées aux entrées non-inverseuse et inverseuse en Ohms ($\Omega$)
* $SR$ : Slew-Rate (vitesse limite de balayage) en Volts par seconde ($\text{V/s}$)
* $f$ : Fréquence du signal en Hertz ($\text{Hz}$)
* $V_p$ : Tension de crête du signal de sortie en Volts ($\text{V}$)

## 3. Le Cas d'Usage Ingénieur
*   **Conditionnement analogique :** Amplifier et décaler la dynamique de tension de capteurs analogiques (ex: pont de Wheatstone) pour l'adapter à la plage de mesure d'un microcontrôleur.
*   **Isolation de signal (Buffer) :** Interposer un montage suiveur de gain unitaire pour isoler une source de haute impédance (ex: diviseur de tension résistif) et attaquer une charge de basse impédance sans atténuer le signal.

## 4. Aide au Diagnostic / Dimensionnement
*   **Règle métier (Stabilité DC) :** Pour annuler l'effet d'offset provoqué par les courants de polarisation, équilibrer les impédances continues vues par les deux entrées ($R_p = R_n$).
*   **Règle métier (GBP) :** Sélectionner un AOP dont le produit Gain-Bande $\text{GBP}$ est au moins $10$ fois supérieur au produit du gain du montage $G_{\text{cl}}$ et de la fréquence maximale du signal $f_{\text{bw}}$.
*   **Piège du Slew-Rate :** Un signal rapide dont la pente maximale dépasse le $SR$ de l'AOP est converti en signal triangulaire en sortie, provoquant une distorsion majeure.
*   **Régime non linéaire :** Si la sortie reste bloquée à une tension proche des rails d'alimentation ($+V_{\text{sat}}$ ou $-V_{\text{sat}}$), vérifier que la contre-réaction est câblée sur la borne inverseuse ($-$) et non sur la borne non-inverseuse ($+$).

## 5. Exemples Concrets d'Application
*   **Amplification de pont de jauge de déformation (statique de précision) :** Utilisation d'un AD8421 (amplificateur d'instrumentation de précision à faible bruit) pour amplifier le signal différentiel d'un capteur de force. La tension d'offset d'entrée $V_{os} = 25\ \mu\text{V}$ et sa dérive thermique de $0.3\ \mu\text{V}/^{\circ}\text{C}$ limitent la dérive du zéro de la balance.
*   **Amplificateur de transimpédance pour photodiode (courants faibles) :** Utilisation d'un OPA320 (amplificateur opérationnel CMOS à courant d'entrée ultra-faible) pour convertir un courant photoélectrique de $100\text{ nA}$ en tension. Son courant de polarisation d'entrée extrêmement bas ($I_b = 0.2\text{ pA}$) évite de fausser la mesure de courant.
*   **Driver d'actionneur piézoélectrique (haute fréquence et dynamique) :** Utilisation d'un NE5532 (amplificateur opérationnel double à faible bruit et forte dynamique) pour générer une onde sinusoïdale de $10\text{ V}$ de crête à $100\text{ kHz}$. Pour éviter la distorsion par Slew-Rate, le composant doit présenter un $SR \ge 2\pi \cdot 100\text{ kHz} \cdot 10\text{ V} \approx 6.28\text{ V/}\mu\text{s}$ (le NE5532 offre $9\text{ V/}\mu\text{s}$, assurant la conformité).

---
**[→ Fiche Détaillée (Démonstrations et Calculs Avancés)](details/02_amplificateur_operationnel_details.md#top)**
