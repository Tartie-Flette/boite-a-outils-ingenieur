<div id="top"></div>

# Fiche 1 : Le Filtrage Passif (RC, LC)

![Schéma et réponse en fréquence](assets/01_filtrage_passif.png)

## Introduction
Cette fiche présente le filtrage passif du premier (RC) et second (LC) ordre, un concept d'analyse fréquentielle fondamental (étudié en classe préparatoire) décliné ici en règles métiers pour l'ingénieur en électronique embarquée. Le filtrage passif permet de séparer les composantes spectrales d'un signal en exploitant la variation d'impédance des composants réactifs (condensateurs et inductances) avec la fréquence, que ce soit pour le conditionnement de signaux de mesure ou pour le lissage d'alimentations de puissance.

## 1. Le Concept Clé (Explication Pédagogique)
Le filtrage passif repose sur un diviseur de tension dont le ratio de transfert dépend de la fréquence.
*   **Le condensateur ($C$) :** Bloque le courant continu (basse fréquence) et se comporte comme un fil conducteur pour les hautes fréquences.
*   **L'inductance ($L$) :** Se comporte comme un fil conducteur en basse fréquence et s'oppose au passage du courant en haute fréquence.
Le filtre RC dissipe l'énergie indésirable par effet Joule dans sa résistance (1er ordre, atténuation de $-20\text{ dB/décade}$), tandis que le filtre LC stocke et réfléchit l'énergie réactive vers la source sans perte active (2nd ordre, atténuation de $-40\text{ dB/décade}$).

## 2. L'Équation Maîtresse
Pour un filtre **RC passe-bas (1er ordre)** :
$$f_c = \frac{1}{2\pi R C}$$

Pour un filtre **LC passe-bas (2nd ordre)** :
$$f_0 = \frac{1}{2\pi \sqrt{L C}} \quad \text{et} \quad Q = \frac{1}{R_s} \sqrt{\frac{L}{C}}$$

*Unités et définitions :*
* $f_c$ : Fréquence de coupure à $-3\text{ dB}$ (seuil où la puissance du signal est divisée par 2) en Hertz ($\text{Hz}$)
* $f_0$ : Fréquence de résonance propre en Hertz ($\text{Hz}$)
* $R$ : Résistance en Ohms ($\Omega$)
* $R_s$ : Résistance série équivalente (ESR) globale en Ohms ($\Omega$)
* $C$ : Capacité en Farads ($\text{F}$)
* $L$ : Inductance en Henrys ($\text{H}$)
* $Q$ : Facteur de qualité (sans unité) mesurant l'amortissement à la résonance

## 3. Le Cas d'Usage Ingénieur
*   **Filtrage de signal (RC) :** Éliminer le bruit haute fréquence avant l'échantillonnage par un CAN (Convertisseur Analogique-Numérique) pour éviter le repliement de spectre (filtre anti-aliasing), ou nettoyer les rebonds d'un interrupteur mécanique.
*   **Filtrage de puissance (LC) :** Lisser le courant alternatif en sortie de convertisseur DC-DC (continu-continu) pour obtenir une tension continue propre, ou concevoir des filtres de compatibilité électromagnétique (CEM) d'entrée.

## 4. Aide au Diagnostic / Dimensionnement
*   **Règle métier (ADC) :** Dimensionner $C_{\text{filtre}} \ge 10 \times C_{\text{sample}}$ du CAN pour stabiliser la tension lors de la phase de charge du bloqueur d'entrée.
*   **Règle métier (Alimentation) :** Placer $f_0$ au moins 10 fois sous la fréquence de commutation $f_{\text{sw}}$ pour garantir une forte atténuation de l'ondulation (minimum $-40\text{ dB}$).
*   **Le piège de la résonance LC :** À la fréquence $f_0$, si l'amortissement est trop faible ($Q$ élevé), le filtre amplifie le bruit au lieu de le réduire. Il faut assurer un amortissement optimal ($Q \approx 0.707$) par une résistance série ou un circuit d'amortissement RC parallèle.
*   **Saturation magnétique :** Une inductance traversée par un courant supérieur à son courant de saturation $I_{\text{sat}}$ peut perdre sa perméabilité, ce qui fait s'effondrer la valeur de $L$ et remonter la fréquence $f_0$.

## 5. Exemples Concrets d'Application
*   **Anti-repliement (RC) :** Devant un ADS1115 (convertisseur analogique-numérique 16 bits), échantillonnant à une fréquence d'échantillonnage $f_s = 860\text{ SPS}$ (Samples Per Second), une cellule $R = 1\text{ k}\Omega$ / $C = 1\ \mu\text{F}$ donne $f_c \approx 159\text{ Hz}$ ($< f_s / 2$).
*   **Anti-rebond bouton (RC) :** Pour un GPIO (entrée/sortie à usage général) de microcontrôleur STM32, un filtre $R = 10\text{ k}\Omega$ / $C = 100\text{ nF}$ filtre les rebonds mécaniques ($\tau = 1\text{ ms}$).
*   **Lissage Buck DC-DC (LC) :** Pour un régulateur TPS54308 (convertisseur abaisseur de tension à découpage, commutant à une fréquence de découpage $f_{\text{sw}} = 350\text{ kHz}$), l'association d'une inductance $L = 4.7\ \mu\text{H}$ et d'un condensateur $C = 22\ \mu\text{F}$ fixe la fréquence propre à $f_0 \approx 15.6\text{ kHz}$, offrant $-54\text{ dB}$ d'atténuation à la fréquence $f_{\text{sw}}$.

---
**[→ Fiche Détaillée (Démonstrations et Calculs Avancés)](details/01_filtrage_passif_details.md#top)**
