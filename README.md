# Enter : la touche Entrée fait enfin un saut de ligne

Une petite boîte à outils pour écrire des prompts confortables : **Entrée = saut de ligne**, **Maj+Entrée = envoyer**.

| Dossier | Pour quoi | Plateforme |
|---|---|---|
| [`enter/`](enter/) | **Enter**, un petit agent de discussion propulsé par Claude | claude.ai (navigateur ou app Claude) |
| [`scripts/claude-bureau/`](scripts/claude-bureau/) | Script AutoHotkey pour l'app de bureau Claude | Windows |
| [`scripts/copilot-office/`](scripts/copilot-office/) | Script AutoHotkey pour Copilot dans Word, Excel, PowerPoint et Outlook classique | Windows |
| [`scripts/chrome/`](scripts/chrome/) | Script Tampermonkey pour claude.ai et chatgpt.com | Chrome |

Chaque dossier de scripts contient un `LISEZMOI.txt` avec l'installation pas à pas.

## Enter, l'agent

- Entrée / Maj+Entrée au choix, personnalités (sympa, pirate, prof patient, poète…) ou prompt libre
- Nom, couleur, taille du texte, fond d'écran (le thème clair ou sombre s'adapte à l'image)
- Français, anglais, espagnol, allemand, avec choix de la langue au premier lancement
- Un petit bonhomme qui suit la souris et escalade les bulles
- Export de la discussion en Markdown, pour l'ajouter à un projet ou une conversation Claude
- Installable comme app depuis l'app de bureau Claude

**Utiliser Enter :** ouvrez la page publiée sur claude.ai : https://claude.ai/artifact/MdtqA4kNYgrrnruDJN3wHC
(le lien fonctionne une fois la page partagée publiquement par son auteur). Chacun discute avec son propre compte Claude, et réglages comme historique restent sur son appareil.

> `enter/index.html` est le code source. Il utilise les fonctions des pages Claude (`claude.use("sample")`) : ouvert ailleurs que sur claude.ai (fichier local, GitHub Pages…), l'interface s'affiche mais ne peut pas joindre Claude. Pour en faire votre version, demandez à Claude de publier ce fichier comme artifact.

## Limites connues

- Les scripts AutoHotkey ne fonctionnent que sous Windows ; le nouvel Outlook n'est pas couvert.
- Sur un PC d'entreprise, installer AutoHotkey ou une extension Chrome peut demander l'accord du service informatique.

## Licence

MIT, voir [LICENSE](LICENSE). Projet indépendant, non affilié à Anthropic, Microsoft ni OpenAI.
