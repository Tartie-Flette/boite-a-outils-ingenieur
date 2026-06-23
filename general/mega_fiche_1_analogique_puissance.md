# Méga-Fiche 1 : Analogique & Puissance

## 1. Amplificateurs Opérationnels (AOP)

### Concepts Vitaux
*   **Régime linéaire :** Contre-réaction négative sur la borne inverseuse ($-$). Court-circuit virtuel : $V_+ = V_-$ ($\epsilon = 0\text{ V}$).
*   **Régime saturé :** Rétroaction positive (borne $+$) ou absence de contre-réaction. La tension de sortie sature aux rails d'alimentation : $V_{\text{out}} = \pm V_{\text{sat}}$.
*   **Impédances limites :** Courants d'entrée nuls ($I_+ = I_- = 0\text{ A}$), impédance d'entrée infinie, impédance de sortie nulle.

### Équations de Dimensionnement
*   **Gain en tension inverseur :** 
    $$A_v = -\frac{R_f}{R_g}$$
*   **Gain en tension non-inverseur :** 
    $$A_v = 1 + \frac{R_f}{R_g}$$
*   **Tension d'erreur totale d'entrée (Offset et Polarisation) :** 
    $$V_{\text{err\_in}} = V_{os} + (R_p \cdot I_{b+} - R_n \cdot I_{b-})$$
*   **Vitesse limite de balayage (Slew-Rate) :** 
    $$SR \ge 2\pi \cdot f \cdot V_p$$
*   **Bande passante utile en boucle fermée :** 
    $$f_{\text{bw}} \le \frac{\text{GBP}}{A_v}$$

*Unités : $A_v$ (sans unité), $R_f, R_g, R_p, R_n$ en Ohms ($\Omega$), $V_{\text{err\_in}}, V_{os}, V_p$ en Volts ($\text{V}$), $I_{b+}, I_{b-}$ en Ampères ($\text{A}$), $SR$ en Volts/seconde ($\text{V/s}$), $\text{GBP}, f, f_{\text{bw}}$ en Hertz ($\text{Hz}$).*

### Règles Métiers & Ordres de Grandeur
*   **Compensation d'offset :** Équilibrer les impédances d'entrée continues pour annuler l'impact de $I_b$ : $R_p = R_f // R_g$.
*   **Marge de bande passante :** Dimensionner l'AOP avec $\text{GBP} \ge 10 \times A_v \cdot f_{\text{max\_signal}}$ pour éviter les rotations de phase et conserver la stabilité.
*   **Courants de commande :** Sélectionner des AOP à entrées CMOS/JFET ($I_b \approx 0.1\text{ pA}$ à $10\text{ pA}$) pour la mesure de courants faibles ou capteurs piézoélectriques, et des AOP bipolaires ($I_b \approx 10\text{ nA}$ à $1\ \mu\text{A}$) pour minimiser le bruit thermique ($e_n < 5\text{ nV/}\sqrt{\text{Hz}}$).

---

## 2. Transistors (Bipolaires, MOSFETs, JFETs)

### Concepts Vitaux
*   **Bipolaire (BJT) :** Transistor commandé en courant ($I_c = \beta \cdot I_b$). Très linéaire, idéal pour le traitement de petits signaux de faible amplitude.
*   **MOSFET :** Transistor commandé en tension ($V_{gs}$) présentant une résistance interne à l'état passant $R_{ds(\text{on})}$. Idéal pour la commutation de puissance rapide.
*   **JFET :** Transistor à effet de champ à très haute impédance d'entrée et très faible bruit, exploité en amplification faible signal (audio/RF).

### Équations de Dimensionnement
*   **Saturation d'un transistor Bipolaire :** 
    $$I_b \ge \frac{I_c}{\beta_{\text{sat}}} \quad \text{avec} \quad \beta_{\text{sat}} \approx 10\text{ à }20\text{ (marge de sécurité)}$$
*   **Pertes par conduction MOSFET :** 
    $$P_{\text{cond}} = R_{ds(\text{on})} \cdot I_{\text{rms}}^2$$
*   **Pertes par commutation MOSFET :** 
    $$P_{\text{sw}} = V_{ds} \cdot I_d \cdot f_{\text{sw}} \cdot \frac{t_{\text{on}} + t_{\text{off}}}{2}$$
*   **Courant crête de grille de MOSFET (Dimensionnement du Driver) :** 
    $$I_{g\text{\_peak}} = \frac{V_{g\text{\_drv}}}{R_{g\text{\_int}} + R_{g\text{\_ext}}}$$

*Unités : $I_b, I_c, I_{\text{rms}}, I_d, I_{g\text{\_peak}}$ en Ampères ($\text{A}$), $R_{ds(\text{on})}, R_{g\text{\_int}}, R_{g\text{\_ext}}$ en Ohms ($\Omega$), $P_{\text{cond}}, P_{\text{sw}}$ en Watts ($\text{W}$), $V_{ds}, V_{g\text{\_drv}}$ en Volts ($\text{V}$), $f_{\text{sw}}$ en Hertz ($\text{Hz}$), $t_{\text{on}}, t_{\text{off}}$ en secondes ($\text{s}$).*

### Règles Métiers & Ordres de Grandeur
*   **Marge de tension de blocage ($V_{ds}$ ou $V_{ce}$) :** Appliquer un coefficient de sécurité de $+20\%$ à $+50\%$ au-dessus de la tension maximale du bus pour absorber les surtensions inductives.
*   **Tension de grille $V_{gs}$ :** Piloter les MOSFETs standards avec $V_{gs} = 10\text{ V}$ à $12\text{ V}$ pour minimiser $R_{ds(\text{on})}$. Utiliser $3.3\text{ V}$ ou $5\text{ V}$ uniquement avec des références spécifiques qualifiées *Logic-Level*.
*   **Protection inductive :** Placer systématiquement une diode de roue libre Schottky à transition rapide en parallèle de toute charge inductive (bobines, moteurs) pour clamer les pointes de surtension transitoires ($V = L \frac{di}{dt}$).

### Tableau Comparatif des Technologies de Transistors
| Propriété | Transistor Bipolaire (BJT) | Transistor MOSFET | Transistor JFET |
| :--- | :--- | :--- | :--- |
| **Variable de commande** | Courant base ($I_b$) | Tension grille ($V_{gs}$) | Tension grille ($V_{gs}$) |
| **Impédance d'entrée** | Faible ($1\text{ k}\Omega - 10\text{ k}\Omega$) | Infinie ($> 10^{12}\ \Omega$, capacitive) | Très élevée ($10^9 - 10^{12}\ \Omega$) |
| **Caractéristique ON** | Tension de saturation $V_{ce(\text{sat})} \approx 0.2\text{ V}$ | Résistance à l'état passant $R_{ds(\text{on})}$ | Résistance à l'état passant $R_{ds(\text{on})}$ |
| **Fréquence maximale** | Moyenne ($< 1\text{ MHz}$) | Ultra-élevée ($> 10\text{ MHz}$) | Élevée (applications petits signaux) |

---

## 3. Filtrage Passif (RC, LC, Pi, RLC)

### Concepts Vitaux
*   **Action fréquentielle :** Diviseur de tension basé sur l'évolution de la réactance capacitive ($X_C = \frac{1}{\omega C}$) et inductive ($X_L = \omega L$).
*   **Filtre RC :** Dissipe l'énergie haute fréquence par effet Joule dans sa résistance. Adapté aux signaux d'instrumentation analogique.
*   **Filtres LC / Filtre en Pi ($\pi$) :** Stockent et réfléchissent l'énergie sans pertes actives. Conçus pour les fortes puissances (alimentations) et la CEM (Compatibilité Électromagnétique).

### Équations de Dimensionnement
*   **Fréquence de coupure RC (1er ordre, $-20\text{ dB/décade}$) :** 
    $$f_c = \frac{1}{2\pi R C}$$
*   **Fréquence propre LC (2nd ordre, $-40\text{ dB/décade}$) :** 
    $$f_0 = \frac{1}{2\pi \sqrt{L C}}$$
*   **Facteur de qualité RLC série (Surtension à la résonance) :** 
    $$Q = \frac{1}{R_s} \sqrt{\frac{L}{C}}$$
*   **Fréquence propre Filtre en Pi CLC (3ème ordre, $-60\text{ dB/décade}$) :** 
    $$f_0 \approx \frac{1}{2\pi \sqrt{L \cdot C_{\text{eq}}}} \quad \text{avec} \quad C_{\text{eq}} = \frac{C_1 \cdot C_2}{C_1 + C_2}$$

*Unités : $f_c, f_0$ en Hertz ($\text{Hz}$), $R, R_s$ en Ohms ($\Omega$), $C, C_1, C_2, C_{\text{eq}}$ en Farads ($\text{F}$), $L$ en Henrys ($\text{H}$), $Q$ (sans unité).*

### Règles Métiers & Ordres de Grandeur
*   **Marge de tension condensateurs :** Appliquer un déclassement (DC bias de tension) de $50\%$ pour les condensateurs MLCC de type X7R. Un condensateur soumis à sa tension nominale peut perdre jusqu'à $60\%$ de sa capacité réelle.
*   **Atténuation d'alimentation :** Pour une alimentation à découpage commutant à $f_{\text{sw}}$, dimensionner $f_0 \le \frac{f_{\text{sw}}}{10}$ pour garantir une atténuation minimale de $-40\text{ dB}$.
*   **Amortissement de résonance LC :** Amortir la résonance du filtre LC en limitant $Q \le 1$ à l'aide d'un bloc d'amortissement RC parallèle ($C_d \ge 4\times C_{\text{principal}}$, $R_d = \sqrt{L/C}$) pour éviter les oscillations destructrices de tension.

---

## 4. Conversion DC/DC (LDO vs Alimentations à Découpage)

### Concepts Vitaux
*   **Régulateur Linéaire LDO :** Régulation continue par dissipation thermique directe de l'excédent de tension. Bruit très faible, mais rendement médiocre si la chute de tension $\Delta V$ est élevée.
*   **Convertisseur Buck (Abaisseur) :** Hachage haute fréquence régulé par PWM et lissage par cellule LC. Excellent rendement ($> 90\%$), mais génère du bruit de découpage.
*   **Convertisseur Boost (Élévateur) :** Accumulation d'énergie magnétique dans une bobine pendant la phase ON, puis décharge vers la sortie lors de la phase OFF.

### Équations de Dimensionnement
*   **Puissance dissipée dans un LDO :** 
    $$P_{\text{diss}} = (V_{\text{in}} - V_{\text{out}}) \cdot I_{\text{out}}$$
*   **Résistance thermique maximale dissipateur/boîtier :** 
    $$R_{\text{th(j-a)}} \le \frac{T_{j\text{\_max}} - T_{\text{amb\_max}}}{P_{\text{diss}}}$$
*   **Rapport cyclique Buck ($D$) :** 
    $$D = \frac{V_{\text{out}}}{\eta \cdot V_{\text{in}}}$$
*   **Rapport cyclique Boost ($D$) :** 
    $$D = 1 - \frac{V_{\text{in}} \cdot \eta}{V_{\text{out}}}$$
*   **Ondulation de courant dans l'inductance (Buck) :** 
    $$\Delta I_L = \frac{V_{\text{out}} \cdot (1 - D)}{L \cdot f_{\text{sw}}}$$

*Unités : $P_{\text{diss}}$ en Watts ($\text{W}$), $V_{\text{in}}, V_{\text{out}}$ en Volts ($\text{V}$), $I_{\text{out}}, \Delta I_L$ en Ampères ($\text{A}$), $R_{\text{th(j-a)}}$ en Degrés Celsius par Watt ($^{\circ}\text{C/W}$), $T_{j\text{\_max}}, T_{\text{amb\_max}}$ en Degrés Celsius ($^{\circ}\text{C}$), $D$ (sans unité, de 0 à 1), $\eta$ (rendement, de 0 à 1), $L$ en Henrys ($\text{H}$), $f_{\text{sw}}$ en Hertz ($\text{Hz}$).*

### Règles Métiers & Ordres de Grandeur
*   **Ondulation de courant d'inductance ($\Delta I_L$) :** Dimensionner l'inductance $L$ pour cibler une ondulation de courant de $30\%$ à $40\%$ du courant nominal de sortie $I_{\text{out\_max}}$.
*   **Courant de saturation d'inductance ($I_{\text{sat}}$) :** Choisir une bobine avec $I_{\text{sat}} \ge I_{\text{out\_max}} + \frac{\Delta I_L}{2} + 20\%\text{ (marge)}$. Une bobine saturée perd sa valeur inductive, faisant grimper l'ondulation et menaçant le régulateur.
*   **Condensateurs de découplage Buck :** Placer des MLCC X7R de faible ESR ($< 10\text{ m}\Omega$) au plus près des broches d'entrée pour minimiser l'inductance de maille parasite responsable du bruit rayonné.

### Tableau Comparatif des Topologies de Régulation
| Propriété | Régulateur Linéaire (LDO) | Buck (Convertisseur Abaisseur) | Boost (Convertisseur Élévateur) |
| :--- | :--- | :--- | :--- |
| **Rendement typique** | Faible ($\approx V_{\text{out}}/V_{\text{in}}$) | Très élevé ($88\% - 95\%$) | Très élevé ($85\% - 92\%$) |
| **EMI / Bruit de sortie** | Ultra-faible ($< 10\ \mu\text{V}_{\text{rms}}$) | Élevé (harmoniques de découpage HF) | Élevé (harmoniques de découpage HF) |
| **Dissipation thermique** | Élevée (dissipation active) | Très faible (pertes de conduction/commutation) | Très faible (pertes de conduction/commutation) |
| **Relation tension E/S** | $V_{\text{out}} < V_{\text{in}}$ | $V_{\text{out}} < V_{\text{in}}$ | $V_{\text{out}} > V_{\text{in}}$ |
| **Nombre de composants** | Minimal (2 condensateurs) | Élevé (bobine, diode Schottky, condensateurs, contrôleur) | Élevé (bobine, diode Schottky, condensateurs, contrôleur) |
