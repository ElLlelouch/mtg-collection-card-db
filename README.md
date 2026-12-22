# MTG Collection — base de cartes

Pipeline qui construit chaque jour la base de cartes de l'application **MTG Collection** à partir
des fichiers bulk de [Scryfall](https://scryfall.com/docs/api/bulk-data), et la publie dans les
releases de ce dépôt.

## Contenu

- `packages/card_db_schema` : schéma partagé (tables drift), format du manifeste, encodages
  (couleurs, finitions, prix en centimes). L'application dépend de ce package.
- `builder` : outil en ligne de commande qui télécharge les fichiers Scryfall, construit les
  fichiers SQLite et prépare leur publication.
- `.github/workflows/build-card-db.yml` : exécution quotidienne et publication.

## Fichiers publiés

Dans la release `card-db-v<schéma>` :

- `manifest.json` : liste des fichiers, avec pour chacun l'empreinte du contenu, l'empreinte
  SHA-256 du fichier compressé, la taille et la date de publication ;
- `base-<empreinte>.sqlite.gz` : cartes uniques, extensions, rulings, impressions anglaises et
  impressions sans équivalent anglais ;
- `pack_<langue>-<empreinte>.sqlite.gz` : impressions d'une langue ;
- `prices-<empreinte>.sqlite.gz` : prix du jour.

Un fichier n'est republié que si son contenu a changé. Si seuls l'identifiant Cardmarket ou
l'horodatage des images ont changé, la publication attend 7 jours au plus (`maxSecondaryDelay`). Les fichiers de la publication précédente
sont conservés une génération de plus.

## Utilisation locale

```sh
dart pub get
cd builder
dart run card_db_builder:build_card_db --download-prefix https://example.org/releases/download
```

Options : `dart run card_db_builder:build_card_db --help`.

## Sources et mentions

- Données et images : [Scryfall](https://scryfall.com). Ce projet suit les
  [règles d'utilisation de Scryfall](https://scryfall.com/docs/api) : pas d'accès payant, en-têtes
  `User-Agent` et `Accept`, une seule requête à l'API par exécution.
- MTG Collection is unofficial Fan Content permitted under the Fan Content Policy. Not
  approved/endorsed by Wizards. Portions of the materials used are property of Wizards of the
  Coast. ©Wizards of the Coast LLC.

## Licence

Code sous licence MIT (voir `LICENSE`). Les données de cartes ne sont pas couvertes par cette
licence.
