# Section « Docs » des réglages — Design

## Intention

TapLoad a gagné des fonctions qui ne se devinent pas : appairage de l'extension avec un code à 4 chiffres, archives et collections TikTok, comptes TikTok multiples, transfert vers le téléphone, Tor. Demande de l'utilisateur : une section **Docs** dans les réglages, avec des tutoriels simples et concis, des illustrations annotées (cercles, flèches, numéros d'étape) et une structure claire pour les fonctions compliquées. Qualité visée : premium, avec du mouvement.

Direction validée par l'utilisateur : **pas à pas animé** (une étape à la fois, grande illustration, annotations qui se dessinent), avec des **scènes dessinées en Flutter** aux couleurs du thème actif, en fr / en / ar.

## Objectifs

1. Une entrée « Docs » dans les réglages de **chaque** design (nocturne, terminal, signal, studio, oled, ios, pastille, porcelaine), dans la barre latérale par défaut et dans le hub mobile.
2. Une page d'accueil qui range les tutos par catégorie ; chaque tuto s'ouvre en pas à pas : 3 à 5 étapes, un titre court, une phrase, une illustration annotée.
3. Les illustrations suivent le design et le mode clair/sombre actifs, la langue, et la direction du texte (RTL en arabe).
4. Textes en fr / en / ar via `lib/l10n/*.arb`.
5. Les mouvements respectent « Réduire les animations » (annotations affichées d'un coup).

## Non-objectifs

- Pas de vraies captures d'écran : elles seraient figées sur un design et une langue et périmées à la prochaine refonte.
- Pas de moteur de recherche, de favoris ni de progression mémorisée dans les Docs.
- Pas de contenu chargé depuis le réseau : tout est dans l'application.
- Les liens contextuels depuis d'autres écrans (par ex. depuis « Navigateurs appairés ») ne sont pas faits en v1. La route accepte seulement `?t=<id>` pour qu'on puisse les ajouter.
- Pas de tuto pour gobird / flux X expérimental ni pour les réglages simples (qualité, dossier de sortie) : le « Tour rapide » existant les couvre.

## Anti-objectifs

- Une section Docs qui existe dans 5 designs sur 8, ou qui y est dessinée différemment à chaque fois.
- Une annotation qui pointe à côté de l'élément (RTL, fenêtre étroite, autre design).
- Un tuto qui décrit un comportement que l'application n'a pas. Chaque étape est vérifiée dans le code ou dans la spec correspondante avant d'être écrite.

## Approches considérées

Mise en page :

- **A. Guide à deux colonnes** (index + lecture) : lisible mais s'écrase dans les cadres étroits de certains designs et sur téléphone.
- **B. Pas à pas animé** : retenu. Marche à toute largeur avec un seul composant pour les 8 designs et le mobile ; c'est la direction la plus riche en mouvement.
- **C. Défilement narratif** à illustration fixe : demande de la largeur, dégrade sur mobile.

Illustrations :

- **Captures réelles + calques d'annotation** : écartées (8 designs × 3 langues × refontes fréquentes, par ex. l'extension refaite il y a deux jours).
- **Scènes dessinées en Flutter** : retenues. Répliques simplifiées des écrans (fenêtre, téléphone, popup de l'extension) construites avec les couleurs de `AppColors`, textes localisés, annotations ancrées aux éléments.

## Conception

### Structure

- Route unique `GoRoute('/settings/docs')` rendue par `DesignedPage(route: DesignRoute.settings, fallback: DocsSettingsView(tutorialId: query 't'))`, comme `/settings/plugins` avec `?plugin=`. Pas de sous-route : la détection de la section ouverte, faite par égalité de chemin dans chaque design, reste correcte.
- Chaque design reçoit la vue en `current` : il la cadre déjà, la page n'est dessinée par aucun design (les 8 gardent leur coque). Les titres de section passent par `SectionTitle`, les cartes par la `panel` de la `DesignSkin`, pour rester dans l'esprit du design.
- Entrées à ajouter (relevées dans le code) : `app_router.dart` ; `sidebar.dart` ; `settings_hub_view.dart` (hub générique et `_OledSettingsHub`) ; `shell_strips.dart` ; `terminal_chrome.dart` (titre) ; `nocturne_settings.dart`, `oled_settings.dart` (+ texte d'accroche `oledLeadDocs`), `ios_settings.dart`, `pastille_settings.dart`, `porcelaine_settings.dart`, `signal_settings.dart`, `studio_settings.dart`, `terminal_settings.dart` (raccourci clavier à choisir, la lettre doit être libre).
- Icône : `Icons.menu_book_outlined`. Libellé : `settingsDocs` (« Docs »).

### Page d'accueil

Liste verticale groupée : titre de catégorie, puis une carte par tuto (icône, titre, une ligne, « N étapes »). Sur Android, les tutos réservés à Windows sont absents.

### Lecteur pas à pas

```
┌ ← Appairer l'extension          étape 2 / 4 ┐
│  ┌───────────────────────────────────────┐ │
│  │  scène (fenêtre / téléphone / popup)  │ │
│  │      ◯ cercle   ↗ flèche   ② pastille │ │
│  └───────────────────────────────────────┘ │
│  Comparer les codes                        │
│  Le code du popup doit être le même…       │
│  ● ● ○ ○            [Précédent] [Suivant]  │
└────────────────────────────────────────────┘
```

- Flèches clavier ← → et Échap ; boutons Précédent / Suivant ; sur la dernière étape, « Terminer » revient à l'accueil. Les points sont cliquables.
- Changement d'étape : fondu enchaîné de la scène, puis les annotations se dessinent dans l'ordre (cercle tracé sur 450 ms, flèche qui suit, pastille qui apparaît). Légère inclinaison en perspective de la scène suivant le pointeur (désactivée avec « Réduire les animations »). Cette inclinaison est le seul effet 3D prévu : le premier à retirer si elle gêne.

### Modèle de contenu

Un tuto est une donnée en code : `DocTutorial { id, category, icon, platforms, steps }` ; une étape : `DocStep { titleKey, bodyKey, scene, annotations }` où `scene` est un widget de scène et `annotations` une liste de `Ring | Arrow | Badge` portant l'`anchor` (nom) de l'élément visé. Les clés de texte pointent vers les `.arb`.

### Scènes et annotations

- Kit de pièces simplifiées : `SceneWindow` (fenêtre de l'app avec rail latéral), `ScenePhone`, `ScenePopup` (popup de l'extension, 360 × 540), `SceneRow`, `SceneButton`, `SceneToggle`, `SceneCard`, `SceneCode` (4 chiffres), `SceneQr`. Une scène assemble ces pièces ; elles se colorent depuis `AppColors` (fond, surface, primaire, bordure, textes).
- **Ancrage** : un élément visé s'enveloppe dans `SceneAnchor(name: …)`. La couche d'annotations retrouve son rectangle après la mise en page (même technique que le spotlight du « Tour rapide », `OnboardingTargets`), donc elle suit la scène à toute largeur et en RTL. Les chiffres du code restent de gauche à droite.
- **Couleur de l'annotation** : une teinte de repère unique par design, prise parmi les couleurs de `AppColors`, choisie pour un contraste d'au moins 3:1 avec la surface de la scène. Vérifié par un test sur tous les presets.

### Catalogue des tutos (v1)

| Catégorie | Tuto | Étapes (esquisse) | Plateformes |
|---|---|---|---|
| Extension | Installer l'extension | Ouvrir Réglages › Plugins ; choisir le navigateur ; confirmer dans le navigateur (mode développeur, Charger l'extension non empaquetée, Ctrl+V ; sous Firefox, confirmer le XPI) ; épingler l'icône | Windows |
| Extension | Appairer avec le code | Ouvrir le popup (badge « ? ») et lire le code ; comparer avec l'invite de l'app ; Autoriser ; retrouver le navigateur dans « Navigateurs appairés » et le révoquer au besoin. À côté : Refuser = pause 10 min, Toujours refuser = 24 h, l'invite expire à 2 min | Windows |
| Extension | Utiliser le panneau | Ouvrir le panneau sur X / TikTok ; sélectionner (clic, Maj+clic, glisser) ; envoyer ; suivre la file en direct ; Like / Favori sur X (avertissement unique) | Windows |
| TikTok | Importer une archive | Exporter les données depuis TikTok ; importer le JSON dans Archives ; choisir le compte (« De quel compte vient cette archive ? ») | Windows, Android |
| TikTok | Gérer plusieurs comptes | Barre de compte en haut des Archives ; sélecteur à partir de 2 comptes ; renommer, supprimer, nouveau compte ; « Oublier @handle » | Windows, Android |
| TikTok | Synchroniser les collections | Garder TikTok ouvert dans le navigateur avec l'extension ; « Synchroniser mes collections » ; la synchro est liée au compte sélectionné et refusée si le navigateur est connecté à un autre compte TikTok | Windows, Android |
| Appareils | Envoyer vers le téléphone | Même Wi-Fi ; scanner le QR ou connexion par IP ; choisir quoi envoyer (créateurs / toute la bibliothèque) ; accepter sur le téléphone ; « uniquement les nouveautés » | Windows, Android |
| Avancé | Passer par Tor | Activer le proxy ; état « Tor est prêt » ; comportement si Tor est indisponible (le téléchargement échoue, il ne contourne pas) | Windows |
| Avancé | Organisation intelligente | Activer le module ; créer une règle de tri ; effet sur un téléchargement | Windows |

Le TikTok « avec comptes multiples » est scindé en trois tutos courts plutôt qu'un seul de 9 étapes (un tuto reste à 3-5 étapes).

### Textes

Environ 9 tutos × (titre, résumé, 3-5 × (titre, texte)) ≈ 90 clés par langue. Phrases courtes, tutoiement comme le reste de l'app, pas de jargon. L'arabe est rédigé par nous : à faire relire par un locuteur natif avant publication.

### Tests et vérification

- Test d'intégrité du catalogue : chaque clé de texte existe en fr / en / ar ; chaque annotation référence une ancre présente dans sa scène ; chaque tuto a 3 à 5 étapes.
- Test widget : chaque tuto, chaque étape, en fr / en / ar, dans au moins deux designs dont un clair : aucune exception ni débordement, annotations résolues (modèle : le test `archive` « account bar in two designs » déjà présent).
- Test de contraste de la teinte d'annotation sur tous les presets.
- Test que la liste de sections de chaque design contient `/settings/docs`.
- Vérification visuelle réelle (Windows et émulateur Android) : captures de l'accueil et d'un tuto dans plusieurs designs, en arabe aussi.
- Avant de conclure : suite de tests complète et `flutter analyze`, avec les chiffres.

## Contraintes

- Aucun package ajouté : `flutter_svg` n'est pas dans les dépendances, les annotations se dessinent en `CustomPainter`.
- Aucun asset ajouté.
- Branche `feat/settings-docs` créée depuis `main` (1d8fae2). Rien n'est poussé sans l'accord de l'utilisateur. `CLAUDE.md` et les fichiers Master Console ne sont pas commités.
- Un seul composant de lecteur partagé par les 8 designs et le mobile ; aucun design ne dessine sa propre variante.

## Laissé au constructeur

- Noms de fichiers et découpage (suggestion : `lib/features/docs/` avec `domain/`, `presentation/scenes/`, `presentation/widgets/`).
- Choix de la lettre de raccourci du design terminal, et de l'ordre exact des entrées dans chaque liste (par défaut juste avant « Avancé » ou en dernier, mais identique partout).
- Détail du contenu des étapes des tutos Tor et Organisation intelligente, à relever dans le code au moment de les écrire.
- Réglage fin des durées d'animation.

## Appels que j'ai faits (à corriger si besoin)

- Périmètre : les neuf tutos sont dans cette livraison. Le plan les range en tranches (socle + tuto d'appairage d'abord, vérifié visuellement, puis les autres) ; « terminé » = les neuf tutos, tests complets et `flutter analyze` verts.
- Scènes à taille fixe (environ 480 × 300 pour fenêtre et téléphone, 360 × 540 pour le popup), réduites uniformément par un `FittedBox` ; la couche d'annotations est dans le même `FittedBox`, donc scènes et annotations se réduisent ensemble. Pas de mise en page réorganisée selon la largeur.
- Teinte de repère : on part de la couleur d'accent du preset et on l'assombrit ou l'éclaircit (`Color.lerp`) jusqu'à 3:1 contre la surface de la scène. Le test vérifie le résultat sur tous les presets.
- Hauteur : le lecteur est une colonne qui défile ; la barre Précédent / Suivant reste épinglée en bas.
- `?t=` inconnu, ou tuto non disponible sur la plateforme : on affiche l'accueil.
- Route unique avec `?t=` plutôt que sous-routes.
- Neuf tutos, dont trois pour TikTok.
- Inclinaison 3D du pointeur : un effet léger, retirable.
- Pas de liens contextuels en v1.
- Réalisation par tranches : socle (kit, ancrage, annotations, lecteur, accueil, entrées dans les 8 designs) avec le tuto d'appairage comme tranche de référence ; puis les autres tutos.
