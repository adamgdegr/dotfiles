# .dotfiles
Scripts, (dot) file configuration(s), and more personal configuration for my current setup.~

## Set up a new Mac

Open Terminal and paste this command to download and run the bootstrap script.

```sh
(installer=$(curl -fsSL https:/s/raw.githubusercontent.com/adamgdegr/dotfiles/main/install.sh) && /bin/bash -c "$installer")
```
If you already have a local checkout, run this from the repository root.

```sh
/bin/bash install.sh
```
