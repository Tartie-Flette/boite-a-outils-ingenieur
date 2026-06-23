# Méga-Fiche 3 : Signal & Automatique

## 1. Traitement du Signal (Continu & Discret)

### Concepts Vitaux
*   **Théorème de Shannon-Nyquist :** La fréquence d'échantillonnage $f_s$ doit être strictement supérieure au double de la fréquence maximale du signal analogique ($f_s > 2 \cdot f_{\text{max}}$) pour éviter le repliement spectral.
*   **Transformée en Z :** Représentation opérationnelle des systèmes discrets (équivalente à Laplace pour les systèmes continus), obtenue par le changement de variable complexe $z = e^{p \cdot T_s}$.
*   **Fenêtrage temporel :** Multiplication du signal par une fenêtre (ex : Hamming ou Hanning) avant calcul de FFT (Fast Fourier Transform) pour atténuer la distorsion spectrale due aux fuites.

### Équations de Dimensionnement
*   **Résolution fréquentielle d'une FFT à $N$ points :** 
    $$\Delta f = \frac{f_s}{N}$$
*   **Théorème du retard temporel discret (Transformée en Z) :** 
    $$\mathcal{Z}\{x[n-k]\} = z^{-k} X(z)$$
*   **Fréquence de Nyquist (limite de repliement) :** 
    $$f_N = \frac{f_s}{2}$$

*Unités : $f_s, f_{\text{max}}, f_N, \Delta f$ en Hertz ($\text{Hz}$), $N, k$ en échantillons (sans unité), $z$ variable complexe (sans unité).*

### Règles Métiers & Ordres de Grandeur
*   **Suréchantillonnage pratique :** Échantillonner à une fréquence réelle $f_s \ge 5\text{ à }10 \times f_{\text{max\_utile}}$ pour simplifier la pente du filtre anti-repliement analogique d'entrée et réduire le retard de groupe.
*   **Choix du nombre de points FFT :** Configurer $N$ sous forme de puissance de 2 ($N = 2^m$, ex : 512, 1024, 2048) pour permettre l'exécution de l'algorithme rapide de Cooley-Tukey.

---

## 2. Filtrage Numérique (FIR & IIR)

### Concepts Vitaux
*   **Filtre FIR (Réponse Impulsionnelle Finie) :** Filtre non récursif (sans rétroaction sur les sorties passées). Toujours stable, phase strictement linéaire possible (pas de distorsion de phase).
*   **Filtre IIR (Réponse Impulsionnelle Infinie) :** Filtre récursif (rétroaction). Pente d'atténuation très forte pour un ordre faible, mais potentiellement instable et phase non linéaire.
*   **Stabilité des filtres discrets :** Tous les pôles de la fonction de transfert en Z doivent se situer strictement à l'intérieur du cercle unité ($|z| < 1$).

### Équations de Dimensionnement
*   **Fonction de transfert en Z d'un filtre FIR d'ordre $M$ :** 
    $$H_{\text{FIR}}(z) = \sum_{i=0}^{M} b_i z^{-i}$$
*   **Fonction de transfert en Z d'un filtre IIR d'ordre $N$ :** 
    $$H_{\text{IIR}}(z) = \frac{\sum_{i=0}^{M} b_i z^{-i}}{1 + \sum_{j=1}^{N} a_j z^{-j}}$$
*   **Transformation Bilinéaire (Tustin - passage de Laplace $p$ à Z) :** 
    $$p \approx \frac{2}{T_s} \frac{1 - z^{-1}}{1 + z^{-1}}$$

*Unités : $b_i, a_j$ coefficients du filtre (sans unité), $M, N$ ordres des filtres (sans unité), $T_s$ période d'échantillonnage en secondes ($\text{s}$).*

### Règles Métiers & Ordres de Grandeur
*   **Instabilité et Virgule Fixe :** Sur les processeurs de signal à virgule fixe ou microcontrôleurs 32 bits standard, implémenter les filtres IIR sous forme de Sections de Second Ordre (SOS, ou Biquads) montées en cascade pour limiter la sensibilité de décalage des pôles due à la quantification des coefficients.
*   **Choix de structure :** Préférer les filtres IIR pour le nettoyage de signaux de capteurs (très faible retard de calcul), et les filtres FIR lorsque la distorsion de phase est interdite (audio professionnel, télécommunications numériques).

### Tableau Comparatif des Filtres Numériques
| Caractéristique | Filtre FIR (Réponse Finie) | Filtre IIR (Réponse Infinie) |
| :--- | :--- | :--- |
| **Stabilité** | Toujours stable (système sans pôles hors origine) | Potentiellement instable (dépendance des coefficients) |
| **Linéarité de phase** | Linéaire (retard de groupe constant dans la bande) | Non linéaire |
| **Pente d'atténuation** | Faible à moyenne pour un coût de calcul donné | Très forte pour un ordre minimal |
| **Mémoire requis** | Élevée (nécessite de nombreux coefficients) | Très faible |

---

## 3. Automatique & Asservissement (Systèmes Continus)

### Concepts Vitaux
*   **Boucle fermée (Rétroaction) :** Réinjection de la mesure de sortie soustraite à la consigne pour compenser les perturbations externes et corriger le comportement dynamique.
*   **Marges de stabilité (Bode/Nyquist) :** Indicateurs de robustesse quantifiant la distance par rapport au point d'oscillation critique $-1$ (Gain à $0\text{ dB}$, Phase à $-180^{\circ}$).
*   **Amortissement ($m$) :** Paramètre sans unité gouvernant le comportement transitoire (oscillatoire pour $m < 1$, apériodique pour $m \ge 1$).

### Équations de Dimensionnement
*   **Fonction de transfert en boucle fermée (FTBF) à retour unitaire :** 
    $$T(p) = \frac{F(p)}{1 + F(p)} \quad \text{avec } F(p) \text{ la fonction de transfert en boucle ouverte (FTBO)}$$
*   **Temps de réponse à $5\%$ d'un second ordre sous-amorti ($m < 0.7$) :** 
    $$t_{r5\%} \approx \frac{3}{m \cdot \omega_0}$$
*   **Premier dépassement relatif ($D\%$, amplitude de la première sur-oscillation) :** 
    $$D\% = 100 \cdot e^{-\frac{\pi m}{\sqrt{1 - m^2}}}$$

*Unités : $T(p), F(p)$ fonctions de transfert complexes (sans unité), $t_{r5\%}$ en secondes ($\text{s}$), $m$ facteur d'amortissement (sans unité), $\omega_0$ pulsation propre en radians par seconde ($\text{rad/s}$), $D\%$ en pourcentage ($\%$).*

### Règles Métiers & Ordres de Grandeur
*   **Marge de phase cible :** Garantir une marge de phase $\text{MP} \ge 45^{\circ}$ (cible industrielle recommandée : $60^{\circ}$ pour un compromis optimal entre rapidité et dépassement minimal).
*   **Marge de gain cible :** Garantir une marge de gain $\text{MG} \ge 6\text{ dB}$ (typiquement $10\text{ dB}$ dans l'industrie pour parer les dérives de tolérance des composants).

---

## 4. Correcteurs & Régulation (PID & Compensation)

### Concepts Vitaux
*   **Correcteur PID :** Structure de régulation combinant l'action instantanée (Proportionnel $P$), corrective de l'erreur statique (Intégral $I$), et anticipatrice (Dérivatif $D$).
*   **Anti-Windup (Anti-saturation de l'intégrale) :** Algorithme bloquant l'accumulation de l'intégrale lorsque l'actionneur physique s'est saturé à ses limites (ex : tension d'alimentation $0-5\text{ V}$ atteinte).
*   **Avance de phase :** Correcteur augmentant localement la phase à la fréquence de coupure pour remonter la marge de stabilité (marge de phase).

### Équations de Dimensionnement
*   **Formule continue du correcteur PID (parallèle standard) :** 
    $$C(p) = K_p \left(1 + \frac{1}{T_i \cdot p} + T_d \cdot p\right)$$
*   **Discrétisation de l'intégrateur (Euler arrière - pas $T_s$) :** 
    $$u_i[n] = u_i[n-1] + K_i \cdot T_s \cdot e[n] \quad \text{avec} \quad K_i = \frac{K_p}{T_i}$$
*   **Discrétisation du terme dérivé avec filtre passe-bas (pulsation de coupure $1/\tau$) :** 
    $$u_d[n] = \frac{\tau}{\tau + T_s} u_d[n-1] + \frac{K_d}{\tau + T_s} (e[n] - e[n-1]) \quad \text{avec} \quad K_d = K_p \cdot T_d$$

*Unités : $K_p$ gain proportionnel (sans unité), $T_i$ temps d'intégration en secondes ($\text{s}$), $T_d$ temps de dérivation en secondes ($\text{s}$), $T_s$ pas d'échantillonnage en secondes ($\text{s}$), $\tau$ constante de temps du filtre dérivé en secondes ($\text{s}$), $e[n]$ signal d'erreur à l'instant $n$ en Volts ou autre unité physique, $u_i[n], u_d[n]$ actions de commande discrètes.*

### Règles Métiers & Ordres de Grandeur
*   **Période d'échantillonnage de régulation ($T_s$) :** Configurer $T_s \le \frac{t_{\text{montée\_système}}}{10}$ ou $T_s \le \frac{1}{20 \cdot f_{\text{coupure\_boucle\_fermée}}}$ pour éviter l'introduction d'un retard de phase numérique déstabilisant ($\Delta \varphi \approx -180^{\circ} \cdot f \cdot T_s$).
*   **Réglage initial de boucle :** Augmenter le gain proportionnel $K_p$ jusqu'à l'apparition d'oscillations auto-entretenues (gain limite $K_u$, période d'oscillation $T_u$), puis appliquer les coefficients de Ziegler-Nichols amortis : $K_p = 0.6 \cdot K_u$, $T_i = 0.5 \cdot T_u$, $T_d = 0.125 \cdot T_u$.
