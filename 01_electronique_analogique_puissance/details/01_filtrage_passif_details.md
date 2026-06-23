<div id="top"></div>

**[← Retour à la fiche principale](../01_filtrage_passif.md#top)**

# Détails Techniques : Filtrage Passif (RC, LC)

## Introduction
Ce document approfondit l'étude physique et la modélisation mathématique du filtrage passif RC (premier ordre) et LC (second ordre). Il détaille les démonstrations des fonctions de transfert dans le domaine de Laplace, quantifie les perturbations induites par l'impédance de charge (effet de charge), expose la méthode de calcul des réseaux d'amortissement (damping) pour maîtriser la résonance des filtres LC de puissance, et compare les différentes technologies de condensateurs et d'inductances réelles.

---

## 1. Modélisation Mathématique (Fonctions de Transfert)

### Le Concept d'Ordre en Filtrage
*Professeur :* L'ordre d'un filtre correspond au nombre de composants réactifs (condensateurs ou inductances) qui stockent de l'énergie. Chaque ordre ajoute une atténuation supplémentaire de $-20\text{ dB/décade}$ dans la bande atténuée. Un filtre du premier ordre (un composant réactif) atténue à $-20\text{ dB/décade}$, tandis qu'un second ordre (deux composants réactifs) atténue à $-40\text{ dB/décade}$.

---

### Filtre RC (Passe-bas du 1er ordre)
En appliquant la règle du pont diviseur de tension dans le domaine de Laplace, la fonction de transfert $H(p)$ s'écrit :
$$H(p) = \frac{V_{\text{out}}(p)}{V_{\text{in}}(p)} = \frac{\frac{1}{C p}}{R + \frac{1}{C p}} = \frac{1}{1 + R C p}$$

En posant $\tau = R C$ (la constante de temps du circuit en secondes, $\text{s}$) et $p = j\omega$ en régime harmonique (où $p$ est la variable de Laplace, $j$ est l'unité imaginaire telle que $j^2 = -1$, et $\omega$ est la pulsation angulaire en radians par seconde, $\text{rad/s}$, avec $\omega = 2\pi f$) :
$$H(j\omega) = \frac{1}{1 + j\frac{\omega}{\omega_c}} \quad \text{avec} \quad \omega_c = \frac{1}{R C} = 2\pi f_c$$

*   **Le point à $-3\text{ dB}$ (Fréquence de coupure $f_c$) :** C'est la fréquence pour laquelle la puissance du signal de sortie est divisée par $2$ ($V_{\text{out}} = V_{\text{in}} / \sqrt{2}$). Le déphasage vaut alors précisément $-45^{\circ}$.
*   **Gain en dB :** $G_{\text{dB}}(\omega) = -20 \log_{10}\left(\sqrt{1 + \left(\frac{\omega}{\omega_c}\right)^2}\right)$ (exprime le rapport d'amplitude $V_{\text{out}}/V_{\text{in}}$ sur une échelle logarithmique)
*   **Phase :** $\varphi(\omega) = -\arctan\left(\frac{\omega}{\omega_c}\right)$ (exprime le déphasage angulaire du signal de sortie par rapport à l'entrée)
*   **Pente d'atténuation :** $-20\text{ dB/décade}$ au-delà de la fréquence de coupure $f_c$ (le signal est divisé par 10 chaque fois que la fréquence est multipliée par 10).

---

### Filtre LC (Passe-bas du 2nd ordre)
Pour un filtre LC idéal avec une résistance série parasite $R_s$ (qui modélise la somme de la résistance interne de la bobine et de l'impédance de sortie de la source) :
$$H(p) = \frac{\frac{1}{C p}}{L p + R_s + \frac{1}{C p}} = \frac{1}{L C p^2 + R_s C p + 1}$$

Sous forme canonique :
$$H(p) = \frac{1}{\frac{p^2}{\omega_0^2} + \frac{2 m}{\omega_0} p + 1}$$

Où :
*   **Fréquence propre :** $f_0 = \frac{\omega_0}{2\pi} = \frac{1}{2\pi\sqrt{L C}}$ (exprimée en Hertz, $\text{Hz}$)
*   **Facteur d'amortissement :** $m = \frac{R_s}{2} \sqrt{\frac{C}{L}} = \frac{1}{2Q}$ (sans unité, détermine la réponse transitoire : apériodique, critique ou oscillante)
*   **Facteur de qualité :** $Q = \frac{1}{R_s} \sqrt{\frac{L}{C}}$ (sans unité, caractérise la hauteur du pic de résonance. Plus la résistance parasite $R_s$ est faible, plus le filtre résonne fortement à la fréquence $f_0$)
*   **Pente d'atténuation :** $-40\text{ dB/décade}$ au-delà de la fréquence propre $f_0$ (le signal est divisé par 100 chaque fois que la fréquence est multipliée par 10).

---

## 2. Analyse d'Impédance et Effet de Charge

Un filtre ne fonctionne jamais de manière isolée. Il est inséré entre une source d'impédance de sortie $Z_g$ (impédance interne du générateur) et une charge d'impédance d'entrée $Z_L$ (impédance du circuit connecté en sortie du filtre).

```
     Z_g
    +---+      +---+
----|   |------|   |----
    +---+      +---+
    Source    Filtre    Charge Z_L
```

### Influence de la résistance de charge $R_L$ sur le filtre RC
Si l'on connecte une résistance de charge $R_L$ en parallèle sur le condensateur $C$, la fonction de transfert devient $H'(p)$ :
$$H'(p) = \frac{R_L // \frac{1}{Cp}}{R + (R_L // \frac{1}{Cp})} = \frac{R_L}{R + R_L} \cdot \frac{1}{1 + (R // R_L) C p}$$

*(Le symbole // désigne la mise en parallèle de deux impédances, soit $A // B = \frac{A \cdot B}{A + B}$)*

Conséquences :
1.  **Atténuation en basse fréquence (courant continu, DC) :** Le gain maximal n'est plus de $0\text{ dB}$ mais est atténué par le pont diviseur résistif : $G_{\text{max}} = 20 \log_{10}\left(\frac{R_L}{R + R_L}\right)$.
2.  **Modification de la fréquence de coupure :** La nouvelle fréquence de coupure réelle $f'_c$ augmente car la résistance équivalente diminue :
    $$f'_c = \frac{1}{2\pi (R // R_L) C} > f_c$$

---

## 3. Techniques d'Amortissement des Filtres LC (Damping)

Dans les alimentations de puissance, une résonance non amortie ($Q$ élevé) peut provoquer :
*   Une amplification importante du bruit à la fréquence $f_0$.
*   Des instabilités si le filtre est connecté en entrée d'un convertisseur régulé (effet de résistance d'entrée négative).

### Solution : L'amortissement RC parallèle (Snubber de puissance)
Pour abaisser le facteur de qualité sans dissiper de puissance en courant continu (DC), on ajoute une branche composée d'un condensateur d'amortissement $C_d$ et d'une résistance d'amortissement $R_d$ en parallèle avec le condensateur de filtrage principal $C$.

```
         L
   +---UUUU---+
   |          |
  [ ] R_s    --- C
   |         ---
  (In)        |       --- C_d
   |          +------- ---
   |          |       [ ] R_d
   |          |        |
  ---        ---      ---
```

*   **Règle de dimensionnement :**
    1.  Choisir le condensateur d'amortissement $C_d \approx 3$ à $4 \times C$.
    2.  Calculer la résistance d'amortissement optimale $R_d$ pour obtenir un amortissement optimal ($Q \approx 0.707$) :
        $$R_d = \sqrt{\frac{L}{C}}$$

---

## 4. Exemples Concrets d'Application Industrielle

### Cas 1 : Filtre Anti-Repliement (Anti-Aliasing) pour ADC (Filtre RC)
*   **Problématique :** Conditionner le signal d'une PT100 (sonde thermométrique de platine présentant une résistance de 100 Ohms à 0°C) connectée à un ADS1115 (convertisseur analogique-numérique 16 bits de type Sigma-Delta) échantillonnant à une fréquence d'échantillonnage $f_s = 860\text{ SPS}$ (échantillons par seconde).
*   **Solution :** Placer un filtre RC passe-bas pour atténuer les bruits haute fréquence (notamment les rayonnements industriels à 50 Hz et radiofréquences) avant l'échantillonnage pour éliminer le repliement de spectre.
*   **Dimensionnement standard :**
    *   Selon le théorème de Shannon-Nyquist, la fréquence de coupure du filtre $f_c$ doit être inférieure à la fréquence de Nyquist (définie par $f_N = f_s / 2 \approx 430\text{ Hz}$).
    *   En choisissant $R = 1\text{ k}\Omega$ (faible impact sur les courants de fuite internes d'entrée de l'ADC) et $C = 1\mu\text{F}$ (condensateur céramique stable) :
        $$f_c = \frac{1}{2\pi \cdot 1000 \cdot 10^{-6}} \approx 159.2\text{ Hz}$$
    *   À la fréquence de Nyquist ($430\text{ Hz}$), l'atténuation du signal est d'environ $-9\text{ dB}$, et le bruit haute fréquence est rejeté efficacement.

---

### Cas 2 : Anti-rebond Matériel de Bouton Poussoir (Filtre RC)
*   **Problématique :** Un interrupteur mécanique (bouton-poussoir de panneau de contrôle) génère des micro-ouvertures et fermetures pendant une durée de rebond de $1$ à $5\text{ ms}$ lors de l'appui. Connecté directement à un GPIO (port d'entrée/sortie numérique à usage général) d'un microcontrôleur STM32 (microcontrôleur 32 bits basé sur un noyau ARM Cortex-M), cela déclenche de multiples interruptions logicielles erronées.
*   **Solution :** Ajouter un filtre RC passe-bas matériel pour lisser la transition de tension.
```
         VCC (3.3V)
          |
         [ ] R_pullup (10k)
          |
          +---------+-------- GPIO (MCU)
          |         |
         --- C     --- S1 (Bouton)
         --- (100n)---
          |         |
         ---       ---
```
*   **Dimensionnement standard :**
    *   En choisissant $R_{\text{pull-up}} = 10\text{ k}\Omega$ et $C = 100\text{ nF}$ :
        $$\tau = R \cdot C = 10\text{ k}\Omega \cdot 100\text{ nF} = 1\text{ ms}$$
    *   La constante de temps $\tau = 1\text{ ms}$ amortit efficacement les rebonds mécaniques sans introduire de retard perceptible par l'utilisateur (le temps de réaction humain moyen lors d'une action d'appui est supérieur à $100\text{ ms}$).

---

### Cas 3 : Filtre de Sortie d'Alimentation à Découpage (Filtre LC)
*   **Problématique :** Un convertisseur abaisseur Buck DC-DC TPS54308 (circuit intégré de régulation à découpage synchrone) commute à une fréquence de découpage $f_{\text{sw}} = 350\text{ kHz}$ pour générer une tension stable de $5\text{ V}$ sous $3\text{ A}$. Sans filtre, la tension de sortie serait un signal créneau oscillant entre $0$ et la tension d'entrée $V_{\text{in}}$.
*   **Solution :** Un filtre LC de puissance passe-bas pour lisser le courant et restreindre l'ondulation résiduelle (ripple de commutation) sous la barre de la tension d'ondulation cible $V_{\text{ripple}} = 20\text{ mV}_{\text{c-c}}$ (millivolts crête à crête).
*   **Dimensionnement standard :**
    *   L'inductance choisie est de $L = 4.7\ \mu\text{H}$ (calculée pour obtenir une ondulation de courant de $30\%$ du courant nominal maximal).
    *   Le condensateur de sortie est un condensateur MLCC (condensateur céramique multicouche) de $C = 22\ \mu\text{F}$ de technologie X7R (présentant une faible résistance série équivalente $\text{ESR} = 5\text{ m}\Omega$).
    *   Calcul de la fréquence propre du filtre LC :
        $$f_0 = \frac{1}{2\pi \sqrt{4.7\cdot 10^{-6} \cdot 22\cdot 10^{-6}}} \approx 15.6\text{ kHz}$$
    *   La fréquence propre ($15.6\text{ kHz}$) est bien inférieure à la fréquence de découpage ($350\text{ kHz}$). L'atténuation du filtre à $350\text{ kHz}$ est de :
        $$\text{Atténuation} \approx -40 \log_{10}\left(\frac{350\text{ kHz}}{15.6\text{ kHz}}\right) \approx -54\text{ dB}$$
    *   L'ondulation de découpage de haute fréquence est atténuée par un facteur d'environ 500, ce qui stabilise la tension sous la barre attendue des $20\text{ mV}$.

---

## 5. Choix Technologiques des Composants

### Condensateurs
*   **Céramiques MLCC (condensateurs céramiques multicouches) :**
    *   *NP0/C0G (diélectrique classe I ultra-stable) :* Dérive thermique quasi nulle, pas de dépréciation de la capacité sous tension continue (DC). Idéal pour filtres de précision analogique. Valeurs de capacité limitées ($< 100\text{ nF}$).
    *   *X7R/X8R (diélectrique classe II de gamme moyenne) :* Bon compromis pour le filtrage et découplage général. Attention au phénomène de coefficient de tension continue (DC Bias) : la capacité réelle chute fortement lorsque la tension de service s'approche de la tension nominale du composant.
    *   *Y5V/Z5U (diélectrique classe II grand public) :* À proscrire en électronique de précision pour tout filtrage critique en raison de sa dérive en température excessive (la capacité peut varier jusqu'à $-80\%$).
*   **Électrolytiques & Polymères (technologies polarisées) :**
    *   *Aluminium standard :* ESR (résistance série équivalente) modérée à élevée, très utile pour l'amortissement passif (damping) des filtres LC, mais présente un vieillissement thermique accéléré.
    *   *Polymère organique :* ESR extrêmement faible, excellente capacité à absorber les courants d'ondulation efficaces ($I_{\text{RMS}}$), parfaits pour le filtrage de sortie des alimentations.

### Inductances
*   **Courant de saturation ($I_{\text{sat}}$) :** Courant maximal pour lequel la valeur inductive de la bobine ne diminue pas de plus de 10% à 30% par rapport à sa valeur nominale à vide. À surdimensionner par rapport au courant crête attendu du circuit.
*   **Résistance série (DCR, résistance ohmique du bobinage) :** Résistance intrinsèque du conducteur cuivre de l'inductance. Détermine les pertes par effet Joule ($P = \text{DCR} \cdot I_{\text{RMS}}^2$, exprimées en Watts, $\text{W}$).

---

**[← Retour à la fiche principale](../01_filtrage_passif.md#top)**
