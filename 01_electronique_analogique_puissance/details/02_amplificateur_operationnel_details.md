<div id="top"></div>

**[← Retour à la fiche principale](../02_amplificateur_operationnel.md#top)**

# Détails Techniques : L'Amplificateur Opérationnel (AOP)

## Introduction
Ce document développe les fondements théoriques de l'amplificateur opérationnel (AOP). Il commence par l'analyse des circuits idéaux en régime linéaire (fondés sur la rétroaction négative et le concept de masse virtuelle étudiés en classe préparatoire), puis approfondit l'étude des non-idéalités physiques (offset, polarisation, réponse en fréquence en boucle ouverte et Slew-Rate). Enfin, il fournit des règles de calcul de dérive et compare les différentes technologies d'AOP.

---

## 1. Modélisation Théorique de l'AOP Idéal (Régime Linéaire)

### Le Concept de Masse Virtuelle et de Rétroaction Négative
*Professeur :* En régime linéaire, la présence d'une rétroaction négative (liaison entre la sortie et l'entrée inverseuse $-$) permet à l'AOP d'ajuster sa tension de sortie pour annuler la différence de potentiel entre ses entrées. On parle de masse virtuelle ou de court-circuit virtuel :
$$\epsilon = V_+ - V_- = 0\text{ V} \quad \Longrightarrow \quad V_+ = V_-$$

Comme l'impédance d'entrée est supposée infinie, aucun courant ne pénètre les entrées de l'AOP :
$$I_+ = I_- = 0\text{ A}$$

### Démonstration du Montage non-inverseur
```
                  |\
      IN ---------| + \
                  |    \______ OUT
             +----| -  /   |
             |    |   /    |
             |    |/       |
             +-----[ R_f ]-+
             |
           [ R_g ]
             |
            --- Masse
```
En appliquant la règle du pont diviseur de tension sur l'entrée inverseuse ($-$) :
$$V_- = V_{\text{out}} \cdot \frac{R_g}{R_f + R_g}$$
Puisque $V_- = V_+$ (régime linéaire) et $V_+ = V_{\text{in}}$ :
$$V_{\text{in}} = V_{\text{out}} \cdot \frac{R_g}{R_f + R_g} \quad \Longrightarrow \quad V_{\text{out}} = \left(1 + \frac{R_f}{R_g}\right) V_{\text{in}}$$

---

## 2. Modélisation fine des imperfections statiques (Offset et Courants)

### Explication Pédagogique du Professeur
*   **La tension d'offset d'entrée ($V_{os}$) :** C'est une tension différentielle parasite interne. Physiquement, elle provient d'une dissymétrie microscopique inévitable lors de la gravure des transistors d'entrée. C'est la tension qu'il faut appliquer entre les deux entrées pour forcer la sortie à $0\text{ V}$.
*   **Les courants de polarisation ($I_b$) :** Ce sont les courants absorbés par les bases (pour les transistors bipolaires) ou fuyant par les grilles (pour les MOSFET/JFET) de l'étage d'entrée pour maintenir les transistors polarisés et actifs.

```
                  V_os
                  +--+
      IN+ --------|  |-------+
                  +--+       |
                            | \
                            |  \
                            |   \
                            | +  \
                            |     \______ OUT
                            |     /
                            | -  /
                            |   /
      IN- ------------------|  /
                            | /
                            |
                         I_b- |  | I_b+
                             v  v  (Courants de polarisation)
```

### Calcul de la tension d'erreur en sortie ($V_{\text{err\_out}}$)
Pour un montage amplificateur non inverseur standard avec un gain en tension en boucle fermée $A_{v} = 1 + \frac{R_f}{R_g}$ :
L'erreur totale générée en sortie s'exprime par :
$$V_{\text{err\_out}} = A_v \cdot V_{os} + R_f \cdot I_{b-} - A_v \cdot R_p \cdot I_{b+}$$
*(où $R_p$ est la résistance connectée à l'entrée non-inverseuse (+) pour adapter l'impédance de source)*

### Compensation des courants de polarisation ($I_b$)
Si l'on choisit la résistance équivalente de l'entrée non-inverseuse telle que :
$$R_p = R_n = R_f // R_g = \frac{R_f \cdot R_g}{R_f + R_g}$$

L'équation d'erreur se simplifie en remplaçant $I_{b+} - I_{b-}$ par le courant de décalage d'entrée $I_{os}$ (Input Offset Current) :
$$V_{\text{err\_out}} = A_v \cdot V_{os} + R_f \cdot (I_{b-} - I_{b+}) = A_v \cdot V_{os} - R_f \cdot I_{os}$$
Comme $I_{os}$ est typiquement 10 fois plus faible que $I_b$, l'erreur globale est grandement réduite.

---

## 3. Analyse de la Bande Passante et Stabilité (GBP)

### Explication Pédagogique du Professeur
*Professeur :* Un AOP idéal aurait un gain infini à toutes les fréquences. En réalité, pour assurer la stabilité et éviter que l'amplificateur n'oscille tout seul (critère de Barkhausen), les constructeurs intègrent un condensateur interne pour forcer le gain à chuter progressivement dès les basses fréquences. Ce comportement est identique à celui d'un intégrateur pur à partir de quelques dizaines de Hertz.

La fonction de transfert en boucle ouverte $A_{\text{ol}}(p)$ s'écrit :
$$A_{\text{ol}}(p) = \frac{A_0}{1 + \frac{p}{\omega_{ol}}}$$

Où :
*   $A_0$ : gain en boucle ouverte à basse fréquence (courant continu, DC), typiquement $100\text{ à }120\text{ dB}$ ($10^5 \text{ à } 10^6 \text{ V/V}$)
*   $\omega_{ol}$ : pulsation de coupure en boucle ouverte (rad/s), souvent très basse (de l'ordre de quelques Hz)
*   $p$ : variable de Laplace ($p = j\omega$)

Pour les fréquences très supérieures à la fréquence de coupure en boucle ouverte ($f \gg f_{ol}$) :
$$A_{\text{ol}}(j\omega) \approx \frac{A_0 \cdot \omega_{ol}}{j\omega} = \frac{\text{GBP}}{j f}$$
Où $\text{GBP}$ (Gain-Bandwidth Product, ou produit gain-bande passante) est la fréquence pour laquelle le gain en boucle ouverte chute à $0\text{ dB}$ ($1\text{ V/V}$).

En boucle fermée avec un facteur de retour $\beta = \frac{R_g}{R_f + R_g}$ :
$$A_{\text{cl}}(p) = \frac{A_{\text{ol}}(p)}{1 + \beta A_{\text{ol}}(p)} \approx \frac{1}{\beta} \cdot \frac{1}{1 + \frac{p}{\beta \cdot \text{GBP}}}$$
Le gain en boucle fermée statique est $G_{\text{cl}} = 1/\beta$, et la fréquence de coupure réelle du montage en boucle fermée $f_{\text{bw}}$ devient :
$$f_{\text{bw}} = \beta \cdot \text{GBP} = \frac{\text{GBP}}{G_{\text{cl}}}$$

---

## 4. Slew-Rate et Vitesse Limite

### Explication Pédagogique du Professeur
*Professeur :* Le Slew-Rate represents l'inertie de l'AOP face à de grandes variations rapides de signal. C'est la vitesse maximale de chargement du condensateur interne de compensation par le courant interne disponible. Si l'entrée demande une variation de tension plus rapide que cette limite physique, la sortie ne peut plus suivre la forme du signal (il y a déformation permanente en rampe linéaire).

### Origine physique
À l'intérieur de l'AOP, le courant de l'étage d'entrée différentiel ($I_{\text{tail}}$) est utilisé pour charger le condensateur interne de compensation fréquentielle ($C_c$). La pente maximale de charge est :
$$SR = \left(\frac{dV_{\text{out}}}{dt}\right)_{\text{max}} = \frac{I_{\text{tail}}}{C_c}$$

### Distorsion Harmonique / Bande Passante Pleine Puissance (FPBW)
Pour un signal sinusoïdal de sortie $v_{\text{out}}(t) = V_p \sin(2\pi f t)$ (où $V_p$ est la tension de crête en Volts, et $f$ est la fréquence en Hertz) :
$$\frac{dv_{\text{out}}}{dt} = 2\pi f V_p \cos(2\pi f t)$$
La pente maximale de ce signal se produit au passage par zéro : $\left(\frac{dv_{\text{out}}}{dt}\right)_{\text{max}} = 2\pi f V_p$.

Pour éviter toute distorsion et saturation en vitesse, il faut impérativement respecter :
$$SR \ge 2\pi \cdot f \cdot V_p$$

La fréquence maximale limite pour une excursion complète de tension (pleine échelle) s'appelle la **Bande Passante Pleine Puissance** (FPBW, Full Power Bandwidth) :
$$f_{\text{FPBW}} = \frac{SR}{2\pi V_{\text{max}}}$$
*(où $V_{\text{max}}$ est la tension d'alimentation ou de saturation maximale de sortie de l'AOP)*

---

## 5. Exemples Concrets d'Application Industrielle

### Cas 1 : Amplification de pont de Wheatstone (AD8421)
*   **Problématique :** Mesurer le poids sur un silo industriel à l'aide d'un capteur de force à pont de jauges de contrainte. La variation de tension différentielle max est de $V_{\text{diff}} = 10\text{ mV}$ pour $1\text{ tonne}$. On veut amplifier ce signal avec un gain de $G = 500$ pour l'adaptation à la dynamique d'un convertisseur analogique-numérique.
*   **Solution :** Utilisation d'un AD8421 (amplificateur d'instrumentation de précision à très haute impédance d'entrée).
*   **Calcul d'erreur statique :**
    *   L'AD8421 présente une tension d'offset d'entrée $V_{os} = 25\ \mu\text{V}$ et une dérive thermique $\Delta V_{os}/\Delta T = 0.3\ \mu\text{V}/^{\circ}\text{C}$.
    *   L'erreur absolue initiale introduite par l'offset en entrée est de $25\ \mu\text{V}$, soit un décalage de poids équivalent à :
        $$\text{Erreur Poids Initial} = \frac{25\ \mu\text{V}}{10\text{ mV}} \times 1000\text{ kg} = 2.5\text{ kg}$$
    *   Si la température dans le local industriel varie de $20^{\circ}\text{C}$ (par exemple de $15^{\circ}\text{C}$ à $35^{\circ}\text{C}$), l'offset varie de $0.3\ \mu\text{V}/^{\circ}\text{C} \times 20^{\circ}\text{C} = 6\ \mu\text{V}$. Cela introduit une dérive de mesure de $0.6\text{ kg}$ sur la pesée. Ce niveau de précision est validé par les exigences de la métrologie industrielle standard.

---

### Cas 2 : Montage Transimpédance pour Photodiode (OPA320)
*   **Problématique :** Mesurer la lumière reçue par une photodiode rapide générant un courant compris entre $0\text{ et }1\ \mu\text{A}$ avec une résistance de contre-réaction $R_f = 1\text{ M}\Omega$ pour obtenir une tension de sortie de $0\text{ à }1\text{ V}$.
*   **Solution :** Un amplificateur transimpédance (I-V converter, convertisseur courant-tension) basé sur un OPA320 (amplificateur opérationnel de technologie CMOS à très faible bruit et courants de polarisation infimes).
*   **Calcul d'erreur de polarisation :**
    *   Si l'on utilisait un AOP bipolaire standard comme le NE5532 (amplificateur opérationnel de technologie bipolaire), son courant de polarisation d'entrée moyen serait de $I_b = 200\text{ nA}$. Ce courant s'écoulerait à travers $R_f$ et générerait une erreur de tension en sortie de :
        $$V_{\text{err}} = R_f \cdot I_b = 1\text{ M}\Omega \cdot 200\text{ nA} = 200\text{ mV}$$
        (Soit une erreur intolérable de $20\%$ de la pleine échelle).
    *   Avec l'OPA320 CMOS, le courant de polarisation d'entrée est de seulement $I_b = 0.2\text{ pA}$ à $25^{\circ}\text{C}$. L'erreur générée est :
        $$V_{\text{err}} = 1\text{ M}\Omega \cdot 0.2\text{ pA} = 0.2\ \mu\text{V}$$
        (L'erreur de polarisation devient totalement négligeable devant la résolution du système).

---

### Cas 3 : Amplificateur de puissance audio / Driver d'actionneur (NE5532 vs LM358)
*   **Problématique :** Transmettre un signal de commande sinusoïdal de $V_p = 10\text{ V}$ de crête à une fréquence $f = 50\text{ kHz}$ vers un circuit de commande de transducteur ultrasonique.
*   **Comparaison technologique :**
    *   Si l'on utilise un AOP économique classique de type LM358 (amplificateur opérationnel double de faible puissance), son Slew-Rate est de seulement $SR = 0.5\text{ V/}\mu\text{s}$.
    *   La vitesse de balayage minimale requise pour notre signal est :
        $$SR_{\text{requis}} = 2\pi \cdot 50\text{ kHz} \cdot 10\text{ V} \approx 3.14\text{ V/}\mu\text{s}$$
    *   Le LM358 est incapable de suivre cette pente. La sortie s'effondre en un signal triangulaire distordu d'amplitude réduite ($\approx 1.6\text{ V}$).
    *   En remplaçant le LM358 par un NE5532 (amplificateur opérationnel bipolaire double haute fidélité), qui possède un $SR = 9\text{ V/}\mu\text{s} > 3.14\text{ V/}\mu\text{s}$, le signal est reproduit en sortie sans aucune distorsion de forme d'onde.

---

## 6. Choix Technologiques des AOP

| Technologie | Tension d'offset ($V_{os}$) | Courant de polarisation ($I_b$) | Densité de Bruit ($e_n$) | Avantages principaux | Inconvénients / Limites | Exemples typiques |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Bipolaire** | Faible ($< 1\text{ mV}$) | Élevé ($10\text{ nA} - 1\ \mu\text{A}$) | Ultra-faible ($< 5\text{ nV/}\sqrt{\text{Hz}}$) | Très faible bruit, grande linéarité | Courants d'entrée élevés, consomme plus | NE5532 (AOP audio double), OP07 (AOP de précision) |
| **CMOS** | Moyen ($1 - 5\text{ mV}$) | Quasi nul ($< 1\text{ pA}$) | Moyen ($10 - 25\text{ nV/}\sqrt{\text{Hz}}$) | Courants d'entrée négligeables, basse tension, Rail-to-Rail | Bruit en $1/f$ élevé aux basses fréquences | OPA320 (AOP CMOS rapide), MCP6002 (AOP faible coût) |
| **JFET** | Moyen ($2 - 5\text{ mV}$) | Très faible ($10 - 100\text{ pA}$) | Faible ($10\text{ nV/}\sqrt{\text{Hz}}$) | Grande impédance d'entrée, vitesse élevée | Sensibilité au renversement de phase (latch-up) | TL072 (AOP classique d'entrée JFET) |
| **Zero-Drift / Chopper** | Ultra-faible ($< 5\ \mu\text{V}$) | Faible ($10 - 100\text{ pA}$) | Faible à Moyen | Dérive thermique nulle, offset quasi inexistant | Bruit de commutation HF (hachage), bande passante limitée | OPA189 (AOP Zero-Drift), LTC2050 (AOP de précision Chopper) |

---

**[← Retour à la fiche principale](../02_amplificateur_operationnel.md#top)**
