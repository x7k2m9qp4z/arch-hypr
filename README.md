# arch-hypr

Projet de bureau Hyprland sur Arch Linux, reproductible en une commande.
Il est d'abord construit et testé dans une machine virtuelle, puis déployé
sur la machine réelle.

## Objectif

`install.sh` reconstruit tout le bureau sur une installation Arch propre :

1. installe les paquets listés dans `packages.txt` (et `packages-vm.txt` avec `--vm`) ;
2. déploie les configurations de `dotfiles/` dans `~/.config` sous forme de liens symboliques ;
3. lie le dossier `wallpapers/` vers `~/Pictures/wallpapers` ;
4. clone (ou met à jour) les applications listées dans `apps/apps.txt`, puis lance leur propre `install.sh` s'il existe.

Le script peut être relancé sans risque. Une config déjà présente dans `~/.config`
est sauvegardée en `<nom>.bak.<date>` avant d'être remplacée.

## Technologies

Ces choix sont une base de départ et sont amenés à changer.

- Système : Arch Linux (gestionnaire de paquets : pacman)
- Compositeur : Hyprland (configuration en Lua : `hyprland.lua`)
- Barre : Waybar
- Lanceur : Wofi
- Terminal : Kitty
- Graphismes : Mesa
- Portail de bureau : xdg-desktop-portal-hyprland
- Police : ttf-dejavu
- Gestion des configs : GNU Stow
- Versionnement : Git
- Script : Bash
- Environnement de test : QEMU/KVM avec virt-manager, `qemu-guest-agent` et `spice-vdagent` dans la VM

## Structure

    arch-hypr/
    ├── install.sh            script d'installation
    ├── packages.txt          paquets installés partout
    ├── packages-vm.txt       paquets installés uniquement avec --vm
    ├── apps/apps.txt         mes applications (un dépôt git par ligne : nom url)
    ├── dotfiles/<outil>/.config/<outil>/   un paquet Stow par outil
    └── wallpapers/           fonds d'écran

Pour remplacer la config d'un outil (par exemple une config de la communauté),
il suffit de remplacer le contenu de son dossier dans `dotfiles/`.
Un dossier sans fichier est ignoré par le script.

## Utilisation

Prérequis : une installation Arch avec un utilisateur disposant de `sudo`,
d'une connexion réseau et de `git`.

    sudo pacman -S git

### Dans la VM de test

    git clone <url_du_depot> arch-hypr
    cd arch-hypr
    ./install.sh --vm

### Sur un PC distant ou la machine réelle

    git clone <url_du_depot> arch-hypr
    cd arch-hypr
    ./install.sh

L'option `--vm` ajoute uniquement les paquets de `packages-vm.txt`
et active `qemu-guest-agent`. Elle ne doit pas être utilisée sur la machine réelle.

### Mettre à jour une machine déjà installée

    cd arch-hypr
    git pull
    ./install.sh

## Ajouter une application perso

Ajouter une ligne dans `apps/apps.txt` :

    monapp https://github.com/utilisateur/monapp.git

Le dépôt est cloné dans `apps/monapp/` (ignoré par git dans ce projet).
Si `apps/monapp/install.sh` existe et est exécutable, il est lancé à la suite.
