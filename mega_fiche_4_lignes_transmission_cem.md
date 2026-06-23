# Méga-Fiche 4 : Lignes de Transmission & CEM

## 1. Lignes de Transmission & Propagation

### Concepts Vitaux
*   **Ligne de transmission :** Structure de guidage de signal requise dès que le temps de montée du signal est court devant le temps de trajet physique sur la ligne.
*   **Impédance caractéristique ($Z_0$) :** Rapport d'amplitude entre l'onde de tension et l'onde de courant se propageant le long de la ligne, indépendant de sa longueur.
*   **Coefficient de réflexion ($\Gamma$) :** Quantité mesurant le niveau de l'onde électromagnétique réfléchie par une discontinuité d'impédance de charge.

### Équations de Dimensionnement
*   **Condition critique de ligne longue (Longueur physique limite $l_{\text{crit}}$) :** 
    $$l_{\text{crit}} \ge \frac{t_r}{2 \cdot t_{pd}}$$
*   **Impédance caractéristique d'une ligne sans perte :** 
    $$Z_0 = \sqrt{\frac{L}{C}}$$
*   **Coefficient de réflexion en charge ($Z_L$) :** 
    $$\Gamma = \frac{Z_L - Z_0}{Z_L + Z_0}$$
*   **Taux d'Ondes Stationnaires (TOS / VSWR) :** 
    $$\text{TOS} = \frac{1 + |\Gamma|}{1 - |\Gamma|}$$
*   **Vitesse de propagation en milieu physique :** 
    $$v = \frac{c}{\sqrt{\epsilon_r}}$$

*Unités : $l_{\text{crit}}$ en mètres ($\text{m}$), $t_r$ (temps de montée à $10\%-90\%$) en secondes ($\text{s}$), $t_{pd}$ (délai de propagation linéique) en secondes/mètre ($\text{s/m}$), $Z_0, Z_L$ en Ohms ($\Omega$), $L$ en Henrys/mètre ($\text{H/m}$), $C$ en Farads/mètre ($\text{F/m}$), $\Gamma, \text{TOS}, \epsilon_r$ (permittivité relative du diélectrique) sans unité, $v, c$ (célérité du vide $\approx 3\cdot 10^8\text{ m/s}$) en mètres/seconde ($\text{m/s}$).*

### Règles Métiers & Ordres de Grandeur
*   **Délai de propagation sur PCB (diélectrique FR4 standard) :** $t_{pd} \approx 6.7\text{ ps/mm}$ (soit environ $150\text{ mm/ns}$ de vitesse de propagation).
*   **Impédance nominale standard :**
    *   Lignes asynchrones rapides et bus simples : $Z_0 = 50\ \Omega$.
    *   Paires différentielles USB : $Z_{\text{diff}} = 90\ \Omega$.
    *   Paires différentielles Ethernet et bus CAN : $Z_{\text{diff}} = 100\ \Omega \text{ à } 120\ \Omega$.
*   **Marge de ligne courte :** L'adaptation d'impédance (ex: résistance de terminaison) n'est pas requise si la longueur physique $l < \frac{t_r}{6 \cdot t_{pd}}$.

---

## 2. Couplage Électromagnétique & Diaphonie (Crosstalk)

### Concepts Vitaux
*   **Courant de retour :** Le courant haute fréquence alternatif emprunte toujours le chemin d'inductance minimale (sous la piste de signal dans le plan de masse continu), et non le chemin de moindre résistance électrique.
*   **Diaphonie capacitive :** Transfert de bruit par couplage de champ électrique dû aux transitions de tension ($\frac{dV}{dt}$) de pistes proches.
*   **Diaphonie inductive :** Transfert de bruit par couplage de champ magnétique dû aux variations de courant ($\frac{dI}{dt}$) de pistes proches.

### Équations de Dimensionnement
*   **Courant de diaphonie capacitive induit :** 
    $$i_{\text{induit}} = C_m \cdot \frac{dv_{\text{agresseur}}}{dt}$$
*   **Tension de diaphonie inductive induite :** 
    $$v_{\text{induite}} = L_m \cdot \frac{di_{\text{agresseur}}}{dt}$$
*   **Inductance d'une boucle plane de surface $S$ :** 
    $$L_{\text{boucle}} \approx \mu_0 \cdot \mu_r \cdot \frac{S}{w}$$

*Unités : $i_{\text{induit}}$ en Ampères ($\text{A}$), $v_{\text{induite}}, v_{\text{agresseur}}$ en Volts ($\text{V}$), $C_m$ (capacité mutuelle) en Farads ($\text{F}$), $L_m$ (inductance mutuelle) en Henrys ($\text{H}$), $L_{\text{boucle}}$ en Henrys ($\text{H}$), $\mu_0$ (perméabilité du vide $= 4\pi \cdot 10^{-7}\text{ H/m}$), $\mu_r$ (perméabilité relative du milieu), $S$ (surface de boucle) en mètres carrés ($\text{m}^2$), $w$ (largeur de piste) en mètres ($\text{m}$).*

### Règles Métiers & Ordres de Grandeur
*   **Règle d'espacement des pistes (Règle des 3W) :** Pour éviter la diaphonie parallèle, séparer les pistes de signal de centre à centre d'une distance minimale égale à $3 \times W$ (où $W$ est la largeur de la piste).
*   **Intégrité du plan de masse :** Interdire le tracé de signaux rapides au-dessus d'une fente ou coupure de plan de masse. Le courant de retour forcé de contourner la fente crée une grande boucle inductive, rayonnant du bruit et générant des réflexions.

---

## 3. Compatibilité Électromagnétique (CEM)

### Concepts Vitaux
*   **Mode Commun (MC) :** Courants indésirables circulant dans le même sens sur les conducteurs actif et de retour, se bouclant par la terre de protection (principale source de rayonnement CEM).
*   **Mode Différentiel (MD) :** Courants utiles circulant en opposition de phase sur les conducteurs d'aller et de retour (mode normal de transmission).
*   **Normes de référence :** Limites de bruit imposées par la CISPR 32 (équipements multimédias/industriels) ou la CISPR 25 (équipements électroniques embarqués pour l'automobile).

### Équations de Dimensionnement
*   **Rayonnement maximal en champ libre de mode différentiel :** 
    $$E_{\text{max\_MD}} \approx \frac{1.32 \cdot 10^{-15} \cdot f^2 \cdot A \cdot I_{\text{MD}}}{d}$$
*   **Rayonnement maximal en champ libre de mode commun :** 
    $$E_{\text{max\_MC}} \approx \frac{1.26 \cdot 10^{-7} \cdot f \cdot L \cdot I_{\text{MC}}}{d}$$

*Unités : $E_{\text{max\_MD}}, E_{\text{max\_MC}}$ (champ électrique) en Volts/mètre ($\text{V/m}$), $f$ en Hertz ($\text{Hz}$), $A$ (surface de boucle) en mètres carrés ($\text{m}^2$), $L$ (longueur de câble) en mètres ($\text{m}$), $I_{\text{MD}}, I_{\text{MC}}$ en Ampères ($\text{A}$), $d$ (distance de mesure) en mètres ($\text{m}$).*

### Règles Métiers & Ordres de Grandeur
*   **Danger du mode commun :** À courant égal, le rayonnement de mode commun est environ $1000$ fois supérieur à celui du mode différentiel. Une intensité parasite de mode commun de seulement $10\ \mu\text{A}$ sur un fil extérieur suffit à faire échouer une certification CEM.
*   **Découpage dynamique :** Implanter des condensateurs de découplage de très faible valeur ($10\text{ nF} - 100\text{ nF}$) directement sur les broches d'alimentation des circuits intégrés pour confiner les pics de courant différentiel au plus près des puces.

### Tableau Comparatif des Modes de Perturbation
| Propriété | Mode Différentiel (MD) | Mode Commun (MC) |
| :--- | :--- | :--- |
| **Sens de circulation** | Opposés sur l'aller et le retour | Identiques sur l'aller et le retour |
| **Cause physique** | Fonctionnement logique normal | Dissymétries de couplages capacitifs/inductifs parasites |
| **Composants de filtrage** | Condensateurs de classe X, inductances simples | Inductances de mode commun, condensateurs de classe Y |
| **Niveau de rayonnement** | Faible (champs magnétiques opposés s'annulant) | Élevé (champs magnétiques s'additionnant) |

---

## 4. Protections CEM & Blindage (ESD, Surtensions, Filtrage)

### Concepts Vitaux
*   **Diode TVS (Transient Voltage Suppressor) :** Composant semi-conducteur à avalanche rapide écrêtant les tensions de surtension transitoires (ESD).
*   **Inductance de mode commun :** Bobine sur tore magnétique forçant l'annulation des courants de mode commun tout en laissant circuler les signaux différentiels utiles.
*   **Effet de peau :** Tendance du courant alternatif à circuler en surface des conducteurs lorsque la fréquence augmente, déterminant l'épaisseur minimale requise d'un blindage.

### Équations de Dimensionnement
*   **Épaisseur de peau ($\delta$) :** 
    $$\delta = \frac{1}{\sqrt{\pi \cdot f \cdot \mu \cdot \sigma}}$$
*   **Atténuation d'absorption par blindage métallique d'épaisseur $t$ :** 
    $$A_{\text{dB}} \approx 8.68 \cdot \frac{t}{\delta}$$
*   **Énergie d'impulsion ESD (Modèle du Corps Humain - HBM) :** 
    $$E = \frac{1}{2} \cdot C_{\text{HBM}} \cdot V_{\text{ESD}}^2$$

*Unités : $\delta, t$ en mètres ($\text{m}$), $f$ en Hertz ($\text{Hz}$), $\mu$ (perméabilité magnétique du métal) en Henrys/mètre ($\text{H/m}$), $\sigma$ (conductivité électrique) en Siemens/mètre ($\text{S/m}$), $A_{\text{dB}}$ en décibels ($\text{dB}$), $E$ en Joules ($\text{J}$), $C_{\text{HBM}}$ (capacité équivalente $= 150\text{ pF}$ selon norme standard IEC 61000-4-2), $V_{\text{ESD}}$ en Volts ($\text{V}$).*

### Règles Métiers & Ordres de Grandeur
*   **Implantation TVS (ESD) :** Placer les diodes de protection TVS au plus près physique du connecteur d'entrée, avant tout autre composant ou piste. Le chemin de décharge vers la masse de châssis doit être le plus court et large possible.
*   **Filtrage RF d'alimentation :** Insérer des perles de ferrite (Ferrite Beads) en série sur les lignes d'alimentation sensibles (sélectionner des ferrites d'impédance $600\ \Omega$ à $1000\ \Omega$ mesurée à la fréquence de $100\text{ MHz}$) pour dissiper les hautes fréquences sous forme de chaleur.
*   **Raccordement de blindage :** Connecter les blindages de câbles en contact de masse circonférentiel à $360^{\circ}$ (presse-étoupe métallique) plutôt que par un simple fil ("pigtail"), ce dernier introduisant une inductance parasite ruinant l'efficacité du blindage en haute fréquence.
