# Fiche A3 : Sécurité Fonctionnelle (Norme ISO 26262)

## 1. Concepts Vitaux
*   **Sécurité Fonctionnelle (ISO 26262) :** Absence de risques inacceptables causés par des comportements défaillants des systèmes électriques, électroniques et programmables embarqués.
*   **ASIL (Automotive Safety Integrity Level) :** Niveau d'intégrité de sécurité de l'automobile (classé de A le moins critique à D le plus critique), qui dicte les exigences de développement et de couverture de diagnostic.
*   **Défaillance aléatoire matérielle :** Panne physique imprévisible d'un composant électronique (ex : court-circuit dans un microcontrôleur) due au vieillissement ou aux contraintes d'utilisation.

## 2. Équations de Dimensionnement
*   **Métrique des défaillances à point unique (SPFM - Single-Point Fault Metric) :**
    $$\text{SPFM} = \frac{\sum (\lambda_{\text{safe}} + \lambda_{\text{MPF\_d}})}{\sum \lambda_{\text{total}}} = 1 - \frac{\sum (\lambda_{\text{SPF}} + \lambda_{\text{RF}})}{\sum \lambda_{\text{total}}}$$
*   **Métrique des défaillances latentes (LFM - Latent Fault Metric) :**
    $$\text{LFM} = \frac{\sum (\lambda_{\text{MPF\_d}} + \lambda_{\text{MPF\_l\_detected}})}{\sum \lambda_{\text{total}} - \sum (\lambda_{\text{SPF}} + \lambda_{\text{RF}})}$$
*   **Probabilité moyenne de défaillance par heure (PMHF - Probabilistic Metric for random Hardware Failures) :**
    $$\text{PMHF} \approx \lambda_{\text{SPF}} + \lambda_{\text{RF}} + \lambda_{\text{MPF\_d}} \cdot \lambda_{\text{MPF\_l}} \cdot T_{\text{service}}$$

*Unités et définitions :*
* $\text{SPFM}, \text{LFM}, \text{PMHF}$ : Indice d'intégrité (en $\%$ pour SPFM/LFM et en $\text{h}^{-1}$ pour la PMHF)
* $\lambda_{\text{total}}$ : Taux de défaillance global du système (exprimé en FIT)
* $\lambda_{\text{safe}}$ : Taux de défaillances sûres (pannes sans effet sur la sécurité)
* $\lambda_{\text{SPF}}$ : Taux de défaillances à point unique (Single-Point Fault, panne détruisant directement la sécurité sans diagnostic)
* $\lambda_{\text{RF}}$ : Taux de défaillances résiduelles (pannes non couvertes par les diagnostics)
* $\lambda_{\text{MPF\_d}}, \lambda_{\text{MPF\_l}}$ : Taux de défaillances multiples (détectées et latentes/non-détectées)
* $T_{\text{service}}$ : Durée de vie opérationnelle du véhicule (en heures, $\text{h}$)
* $\text{FIT (Failure In Time)} = 1 \text{ défaillance} / 10^9 \text{ heures de fonctionnement}$ (unité standard de fiabilité matérielle)

## 3. Règles Métiers & Ordres de Grandeur
*   **Exigences métriques par niveau ASIL :**
    *   **ASIL B :** $\text{SPFM} \ge 90\% \quad ; \quad \text{LFM} \ge 60\% \quad ; \quad \text{PMHF} < 100\text{ FIT}$
    *   **ASIL C :** $\text{SPFM} \ge 97\% \quad ; \quad \text{LFM} \ge 80\% \quad ; \quad \text{PMHF} < 100\text{ FIT}$
    *   **ASIL D :** $\text{SPFM} \ge 99\% \quad ; \quad \text{LFM} \ge 90\% \quad ; \quad \text{PMHF} < 10\text{ FIT}$
*   **Mécanismes de diagnostic matériels :**
    *   *Microcontrôleur (ASIL D) :* Architecture Lockstep (deux cœurs CPU exécutant le même code en parallèle avec comparateur matériel) et mémoire RAM avec détection/correction d'erreurs ECC (Error Correcting Code).
    *   *Alimentation :* Circuit intégré de gestion d'énergie PMIC (Power Management IC) doté de comparateurs de fenêtres de surtension/sous-tension (OV/UV) et chien de garde (Watchdog) externe actif de type question/réponse.

## 4. Tableau de Détermination du Niveau ASIL
Le niveau ASIL est défini par le produit de trois critères : la **Gravité (S)** des dommages, l'**Exposition (E)** à la situation de conduite, et la **Contrôlabilité (C)** par le conducteur.

| Gravité (Severity) | Exposition (Exposure) | Contrôlabilité (Controllability) C1 (Facile) | Contrôlabilité C2 (Moyenne) | Contrôlabilité C3 (Difficile) |
| :--- | :--- | :--- | :--- | :--- |
| **S1 (Léger)** | **E1 / E2 / E3 / E4** | QM (Qualité Standard) | QM | QM |
| **S2 (Moyen)** | **E1 / E2 / E3** | QM | QM | QM |
| | **E4 (Très fréquent)** | QM | ASIL A | ASIL B |
| **S3 (Grave/Mortel)**| **E1 (Très rare)** | QM | QM | QM |
| | **E2 (Rare)** | QM | QM | ASIL A |
| | **E3 (Moyen)** | QM | ASIL A | ASIL B |
| | **E4 (Très fréquent)** | ASIL A | ASIL B | **ASIL D** |
