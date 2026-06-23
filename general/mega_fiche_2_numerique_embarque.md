# Méga-Fiche 2 : Numérique & Embarqué

## 1. Microcontrôleurs & Architectures (MCU/CPU)

### Concepts Vitaux
*   **Von Neumann vs Harvard :** Partage des bus de données/instructions (goulot d'étranglement Von Neumann) vs bus séparés (accès mémoire simultané, plus rapide).
*   **Interruption (ISR) :** Mécanisme matériel suspendant le flux d'exécution courant pour traiter un événement externe/interne prioritaire via un vecteur dédié.
*   **DMA (Direct Memory Access) :** Copie de données mémoire-mémoire ou périphérique-mémoire autonome, déchargeant le CPU de la gestion des transferts.

### Équations de Dimensionnement
*   **Temps de cycle d'horloge ($t_{\text{clk}}$) :** 
    $$t_{\text{clk}} = \frac{1}{f_{\text{cpu}}}$$
*   **Latence d'interruption théorique ($T_{\text{latency}}$) :** 
    $$T_{\text{latency}} = (N_{\text{cycles\_context\_save}} + N_{\text{cycles\_pipeline\_flush}}) \cdot t_{\text{clk}}$$

*Unités : $t_{\text{clk}}, T_{\text{latency}}$ en secondes ($\text{s}$), $f_{\text{cpu}}$ en Hertz ($\text{Hz}$), $N_{\text{cycles\_context\_save}}, N_{\text{cycles\_pipeline\_flush}}$ en cycles d'horloge (sans unité).*

### Règles Métiers & Ordres de Grandeur
*   **DMA vs Scrutation (Polling) :** Utiliser systématiquement le DMA pour des volumes de transfert supérieur à 64 octets (ex : buffers SPI, UART, ou ADC) pour éviter de saturer le CPU en interruptions.
*   **Chien de garde (Watchdog WDT) :** Initialiser le WDT matériel dès les premières lignes du bootloader. Son rafraîchissement doit s'effectuer uniquement dans la boucle principale principale, jamais sous interruption (une routine ISR pouvant tourner en boucle même en cas de plantage du flux principal).

---

## 2. Mémoires Embarquées (SRAM, Flash, EEPROM)

### Concepts Vitaux
*   **SRAM (Static RAM) :** Mémoire volatile rapide (technologie à 6 transistors), utilisée pour la pile (Stack) et le tas (Heap).
*   **Flash :** Mémoire non-volatile effaçable par bloc/secteur et programmable par page. Vitesse de lecture moyenne, écriture lente.
*   **EEPROM :** Mémoire non-volatile adressable et modifiable à l'octet. Endurance d'écriture élevée.

### Équations de Dimensionnement
*   **Vitesse d'accès maximale sans état d'attente (Wait States) :** 
    $$f_{\text{cpu\_max\_no\_wait}} = \frac{1}{t_{\text{access\_flash}}}$$
*   **Endurance de vie estimée (années) :** 
    $$\text{Durée}_{\text{vie}} = \frac{\text{Endurance}_{\text{max\_cycles}}}{N_{\text{ecritures\_jour}} \cdot 365}$$

*Unités : $f_{\text{cpu\_max\_no\_wait}}$ en Hertz ($\text{Hz}$), $t_{\text{access\_flash}}$ en secondes ($\text{s}$), $\text{Endurance}_{\text{max\_cycles}}$ en cycles (sans unité), $N_{\text{ecritures\_jour}}$ en cycles d'écriture par jour (sans unité).*

### Règles Métiers & Ordres de Grandeur
*   **Wait States :** La mémoire Flash interne d'un MCU a un temps d'accès typique de $30\text{ ns}$. Au-delà d'une fréquence CPU d'environ $30\text{ MHz}$, configurer des états d'attente (Wait States/Latency) dans les registres du contrôleur Flash sous peine de corruption d'instructions.
*   **Marge de Stack (Pile) :** Allouer une taille de pile intégrant au moins $+25\%$ de marge de sécurité par rapport à l'utilisation maximale estimée (incluant les pires cas d'interruptions imbriquées) pour interdire tout débordement de pile (Stack Overflow).

---

## 3. Entrées/Sorties & Convertisseurs (GPIO, ADC/DAC)

### Concepts Vitaux
*   **GPIO Push-Pull vs Open-Drain :** Commande active pour les niveaux haut et bas (2 MOSFETs complémentaires) vs commande active au niveau bas uniquement (nécessite une résistance de tirage vers le haut pour le niveau haut).
*   **ADC (Convertisseur Analogique-Numérique) :** Discrétisation en temps (échantillonnage) et quantification en amplitude (résolution) d'un signal analogique continu.

### Équations de Dimensionnement
*   **Résolution en tension (Pas de quantification / LSB) :** 
    $$q = \frac{V_{\text{ref+}} - V_{\text{ref-}}}{2^N}$$
*   **Rapport Signal sur Bruit de quantification idéal (SNR) :** 
    $$\text{SNR}_{\text{dB}} = 6.02 \cdot N + 1.76$$
*   **Temps de charge minimal du condensateur d'échantillonnage de l'ADC :** 
    $$t_{\text{sample}} \ge \ln(2^{N+1}) \cdot (R_{\text{source}} + R_{\text{adc\_switch}}) \cdot C_{\text{adc\_sample}}$$

*Unités : $q, V_{\text{ref+}}, V_{\text{ref-}}$ en Volts ($\text{V}$), $N$ (nombre de bits de l'ADC, sans unité), $\text{SNR}_{\text{dB}}$ en décibels ($\text{dB}$), $t_{\text{sample}}$ en secondes ($\text{s}$), $R_{\text{source}}, R_{\text{adc\_switch}}$ en Ohms ($\Omega$), $C_{\text{adc\_sample}}$ en Farads ($\text{F}$).*

### Règles Métiers & Ordres de Grandeur
*   **Impédance de source pour ADC :** Pour maintenir la précision de conversion (erreur inférieure à 1/2 LSB) sans augmenter exagérément $t_{\text{sample}}$, l'impédance de sortie du capteur d'entrée doit être $R_{\text{source}} \le 10\text{ k}\Omega$ (sinon intercaler un AOP suiveur de tension).
*   **Filtre Anti-repliement :** Placer un filtre RC d'entrée devant l'ADC avec une fréquence de coupure respectant Shannon-Nyquist : $f_c < \frac{f_s}{2}$ (où $f_s$ est la fréquence d'échantillonnage).

### Tableau Comparatif des Architectures ADC
| Caractéristique | ADC de type Flash | ADC à approximations successives (SAR) | ADC de type Sigma-Delta ($\Sigma\Delta$) |
| :--- | :--- | :--- | :--- |
| **Vitesse typique** | Ultra-rapide ($> 1\text{ GSPS}$) | Moyenne ($100\text{ kSPS} - 10\text{ MSPS}$) | Faible ($< 100\text{ kSPS}$) |
| **Résolution standard** | Faible ($6 - 8\text{ bits}$) | Moyenne ($10 - 16\text{ bits}$) | Très élevée ($16 - 24\text{ bits}$) |
| **Complexité silicium**| Très élevée ($2^N - 1$ comparateurs) | Très faible | Moyenne |
| **Application cible** | Oscilloscopes, RF ultra-rapide | Capteurs industriels, GPIO analogique | Métrologie, mesures de haute précision |

---

## 4. Protocoles de Communication Embarqués (UART, I2C, SPI, CAN)

### Concepts Vitaux
*   **UART :** Protocole asynchrone bidirectionnel simultané (Full-Duplex) point-à-point sans ligne d'horloge.
*   **I2C :** Bus bifilaire synchrone semi-duplex à drain ouvert. Supporte le multi-maître par adressage logiciel.
*   **SPI :** Bus synchrone à 4 fils, Full-Duplex à très haut débit. Adressage physique par broche CS (Chip Select) dédiée.
*   **CAN :** Bus différentiel asynchrone robuste pour réseaux embarqués (automobile/industriel) à arbitrage de collision par identifiant.

### Équations de Dimensionnement
*   **Débit utile en transmission UART :** 
    $$\text{Débit}_{\text{utile}} = \text{Baudrate} \cdot \frac{N_{\text{données}}}{N_{\text{données}} + N_{\text{start}} + N_{\text{stop}} + N_{\text{parité}}}$$
*   **Résistance de pull-up minimale pour bus I2C (limitation courant à $3\text{ mA}$) :** 
    $$R_{\text{pullup\_min}} = \frac{V_{cc} - V_{\text{ol\_max}}}{3\cdot 10^{-3}}$$
*   **Résistance de pull-up maximale pour bus I2C (temps de montée $t_r$ limité par la capacité du bus $C_{\text{bus}}$) :** 
    $$R_{\text{pullup\_max}} = \frac{t_r}{0.8473 \cdot C_{\text{bus}}}$$

*Unités : $\text{Débit}_{\text{utile}}$ en bits/seconde ($\text{bit/s}$), $\text{Baudrate}$ en bauds ($\text{Bd}$), $N$ (nombre de bits, sans unité), $R_{\text{pullup\_min}}, R_{\text{pullup\_max}}$ en Ohms ($\Omega$), $V_{cc}, V_{\text{ol\_max}}$ en Volts ($\text{V}$), $t_r$ en secondes ($\text{s}$), $C_{\text{bus}}$ en Farads ($\text{F}$).*

### Règles Métiers & Ordres de Grandeur
*   **Impédance de ligne et vitesse SPI :** Au-delà d'une fréquence d'horloge SPI de $10\text{ MHz}$, la longueur des pistes du bus doit rester inférieure à $10 - 15\text{ cm}$ pour éviter les rebonds et réflexions de signaux rapides (sinon ajouter des résistances d'adaptation série de $33\ \Omega$ à $47\ \Omega$ en sortie des drivers).
*   **Terminaison de bus CAN :** Un bus CAN nécessite impérativement deux résistances de terminaison de $120\ \Omega$ (puissance nominale $\ge 0.25\text{ W}$) situées à chaque extrémité physique de la ligne différentielle pour prévenir les ondes stationnaires.
*   **Valeur typique résistance de pull-up I2C :** 
    *   $4.7\text{ k}\Omega$ pour un fonctionnement en mode standard à $100\text{ kHz}$.
    *   $2.2\text{ k}\Omega$ pour un fonctionnement en mode rapide à $400\text{ kHz}$ ou pour compenser une capacité de ligne élevée.
