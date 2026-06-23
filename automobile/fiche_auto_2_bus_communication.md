# Fiche A2 : Le Bus CAN, CAN-FD & LIN

## 1. Concepts Vitaux
*   **Bus CAN (Controller Area Network - ISO 11898) :** Bus de communication différentiel, asynchrone et robuste, utilisant un mécanisme d'arbitrage bit à bit basé sur des niveaux dominant (niveau logique 0, lignes actives) et récessif (niveau logique 1, lignes passives).
*   **CAN-FD (Flexible Data-rate) :** Évolution du bus CAN classique permettant d'augmenter le débit binaire (jusqu'à $5\text{ Mbps}$) pendant la transmission du champ de données et d'étendre la charge utile de la trame.
*   **Bus LIN (Local Interconnect Network) :** Bus de communication monofilaire, asynchrone, de type maître/esclaves à bas coût, conçu pour l'interconnexion d'organes de carrosserie non critiques (lève-vitres, rétroviseurs).

## 2. Équations de Dimensionnement
*   **Résistance équivalente de terminaison du bus CAN (adaptation d'impédance) :**
    $$R_{\text{term\_eq}} = R_{\text{term1}} // R_{\text{term2}} = 60\ \Omega \quad \text{avec} \quad R_{\text{term1}} = R_{\text{term2}} = 120\ \Omega$$
*   **Vitesse de transmission maximale théorique liée à la longueur physique du bus ($L$) :**
    $$f_{\text{bit\_max}} \le \frac{1}{2 \cdot (t_{\text{prop}} \cdot L + t_{\text{tx\_rx}} + t_{\text{ctrl}})}$$
*   **Impédance caractéristique différentielle nominale de la paire torsadée CAN :**
    $$Z_{\text{diff}} \approx \sqrt{\frac{L_{\text{piste}}}{C_{\text{piste}}}} \approx 120\ \Omega$$

*Unités et définitions :*
* $R_{\text{term\_eq}}, R_{\text{term1}}, R_{\text{term2}}, Z_{\text{diff}}$ : Résistances et impédances en Ohms ($\Omega$)
* $f_{\text{bit\_max}}$ : Débit binaire maximal en bits par seconde ($\text{bit/s}$)
* $L$ : Longueur maximale physique du bus en mètres ($\text{m}$)
* $t_{\text{prop}}$ : Délai de propagation linéique du câble en secondes par mètre ($\text{s/m}$, typiquement $5\text{ ns/m}$)
* $t_{\text{tx\_rx}}$ : Temps de traversée interne cumulé de l'émetteur-récepteur (transceiver) en secondes ($\text{s}$)
* $t_{\text{ctrl}}$ : Temps de traitement du contrôleur de protocole en secondes ($\text{s}$)
* $L_{\text{piste}}, C_{\text{piste}}$ : Inductance et capacité linéiques de la ligne en Henrys/mètre ($\text{H/m}$) et Farads/mètre ($\text{F/m}$)

## 3. Règles Métiers & Ordres de Grandeur
*   **Terminaison Split (Filtrage CEM) :** Préférer une terminaison split composée de deux résistances de $60\ \Omega$ en série avec un condensateur de $4.7\text{ nF}$ relié à la masse au milieu. Ce montage filtre les parasites de mode commun HF (haute fréquence) sans modifier l'impédance de mode différentiel de $120\ \Omega$.
*   **Capacitance parasite de protection :** Pour le CAN-FD à $5\text{ Mbps}$, choisir une diode de protection TVS (Transient Voltage Suppressor) bidirectionnelle avec une capacité parasite maximale de $C_{\text{TVS}} < 15\text{ pF}$ pour ne pas arrondir les fronts montants/descendants des bits.
*   **Configuration LIN :** Tension de ligne LIN oscillant entre la masse ($0\text{ V}$, niveau dominant) et la tension batterie du véhicule ($12\text{ V}$, niveau récessif). Nécessite une résistance de tirage (pull-up) de $1\text{ k}\Omega$ (côté maître) ou $30\text{ k}\Omega$ (côté esclave).

## 4. Tableau Comparatif des Réseaux Automobiles
| Paramètre | Bus LIN | Bus CAN Classique | Bus CAN-FD |
| :--- | :--- | :--- | :--- |
| **Support physique** | Monofilaire (1 fil de signal + masse) | Paire torsadée blindée ou non (2 fils) | Paire torsadée blindée ou non (2 fils) |
| **Vitesse (Débit)** | Faible (max $20\text{ kbps}$) | Moyenne (max $1\text{ Mbps}$, typique $500\text{ kbps}$) | Élevée (jusqu'à $5\text{ Mbps}$ en phase de données) |
| **Taille de charge utile**| $1 - 8\text{ octets}$ | $0 - 8\text{ octets}$ | $0 - 64\text{ octets}$ |
| **Topologie** | Maître unique / Multi-esclaves (max 16) | Multi-maîtres (arbitrage par priorité) | Multi-maîtres (arbitrage par priorité) |
| **Niveaux de tension** | Récessif : $V_{\text{bat}}$ ($12\text{ V}$) ; Dominant : $0\text{ V}$ | Différentiel ($V_{\text{diff}} = V_{\text{CANH}} - V_{\text{CANL}}$) ; Récessif : $0\text{ V}$ ; Dominant : $2\text{ V}$ | Différentiel ($V_{\text{diff}}$) ; Récessif : $0\text{ V}$ ; Dominant : $2\text{ V}$ |
