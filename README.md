# restriktor.org

Broncode van de website [restriktor.org](https://restriktor.org), gebouwd met
[Quarto](https://quarto.org).

## Structuur

| Map/bestand | Inhoud |
|---|---|
| `_quarto.yml` | Configuratie: navigatie, zijbalken, thema |
| `index.qmd` | Homepage (incl. nieuws) |
| `why/`, `gettingstarted.qmd`, `about.qmd` | Algemene pagina's |
| `tutorial/` | Tutorial over informatieve hypothesetoetsen (`restriktor()`, `iht()`) |
| `goric/` | Introductie GORIC(A) |
| `articles.qmd` | Automatisch overzicht van de pakketvignettes |
| `history/` | Versiegeschiedenis |
| `references/` | Literatuur |
| `assets/` | Logo, favicon, lettertype, thema (`theme.scss`) en `styles.css` |
| `.htaccess` | Doorverwijzingen van oude URL's (Apache/Plesk) |

De vignettes worden **niet** in deze repo bewaard: `scripts/fetch-vignettes.sh`
haalt ze bij elke build op uit
[LeonardV/restriktor](https://github.com/LeonardV/restriktor/tree/master/vignettes).
Een nieuwe of aangepaste vignette in het pakket verschijnt dus vanzelf op de site.

## Lokaal bouwen

Benodigd: [Quarto](https://quarto.org/docs/get-started/), R ≥ 4.0 en de
R-pakketten `restriktor`, `knitr`, `rmarkdown`, `bain`, `metafor`, `sandwich`.

```bash
quarto preview      # live voorbeeld tijdens het schrijven
quarto render       # volledige site in _site/
```

Alle R-code wordt bij elke build opnieuw uitgevoerd, zodat de output altijd
overeenkomt met de geïnstalleerde restriktor-versie.

## Onderhoud

- **Nieuwe release:** voeg een regel toe aan *News* in `index.qmd` en een sectie
  in `history/index.qmd`.
- **Nieuwe tutorialpagina:** maak een `.qmd` in `tutorial/` en voeg die toe aan
  de zijbalk in `_quarto.yml`.
- **Publiceren:** gebeurt automatisch via GitHub Actions
  (`.github/workflows/publish.yml`) bij een push naar `master`/`main`.
