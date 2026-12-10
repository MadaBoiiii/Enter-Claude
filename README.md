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

**Voir Enter :** https://claude.ai/artifact/MdtqA4kNYgrrnruDJN3wHC
Ce lien public sert de vitrine : on peut essayer l'interface, mais l'agent ne répond pas aux visiteurs (Claude ne peut pas être interrogé depuis un lien public).

### Avoir son propre Enter (2 minutes)

Pour discuter vraiment avec Enter, publiez votre copie sur votre compte Claude :

1. Téléchargez [`enter/index.html`](enter/index.html) (bouton **Download raw file** sur la page du fichier).
2. Ouvrez une conversation sur [claude.ai](https://claude.ai), joignez le fichier et collez ce message :

   > Publie ce fichier index.html tel quel comme artifact, sans modifier le code. C'est Enter, un agent de discussion du dépôt github.com/MadaBoiiii/Enter-Claude. Déclare les capacités sample, desktop et downloads pour que la page puisse interroger Claude, s'installer comme app et télécharger les exports.

3. Ouvrez la page que Claude vous donne : au premier message, autorisez-la à utiliser Claude.

Votre copie utilise votre compte Claude ; vos réglages et votre historique restent sur votre appareil. Pour une nouvelle version d'Enter, refaites la même chose avec le fichier à jour, en demandant à Claude de mettre à jour votre artifact existant.

> `enter/index.html` utilise les fonctions des pages Claude (`claude.use("sample")`) : ouvert ailleurs que sur claude.ai (fichier local, GitHub Pages…), l'interface s'affiche mais ne peut pas joindre Claude.

## Limites connues

- Les scripts AutoHotkey ne fonctionnent que sous Windows ; le nouvel Outlook n'est pas couvert.
- Sur un PC d'entreprise, installer AutoHotkey ou une extension Chrome peut demander l'accord du service informatique.

## Licence

MIT, voir [LICENSE](LICENSE). Projet indépendant, non affilié à Anthropic, Microsoft ni OpenAI.
