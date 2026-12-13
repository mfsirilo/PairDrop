> **SecDrop** é um fork do [PairDrop](https://github.com/schlagmichdoch/PairDrop) com criptografia de ponta a ponta no modo WebSocket ([detalhes](ws-e2e.md)). Este guia vem do projeto original: links para `pairdrop.net`, imagens Docker e releases continuam apontando para o PairDrop original.

# How-To

## Send directly from share menu on iOS
I created an iOS shortcut to send images, files, folder, URLs \
or text directly from the share-menu 
https://routinehub.co/shortcut/13990/

[//]: # (Todo: Add screenshots)

<br>

## Send directly from share menu on Android
The [Web Share Target API](https://developer.mozilla.org/en-US/docs/Web/Manifest/share_target) is implemented.

When the PWA is installed, it will register itself to the share-menu of the device automatically.

<br>

## Send directly via command-line interface
Send files or text with SecDrop via command-line interface. \
This opens SecDrop in the default browser where you can choose the receiver.

### Usage
```bash
secdrop -h
```
```
Send files or text with SecDrop via command-line interface.
Current domain: https://pairdrop-dev.onrender.com/

Usage:
Open SecDrop:		secdrop
Send files:		secdrop file1/directory1 (file2/directory2 file3/directory3 ...)
Send text:		secdrop -t "text"
Specify domain:		secdrop -d "https://snapdrop.rvdti.com.br/"
Show this help text:	secdrop (-h|--help)

This secdrop-cli version was released alongside v1.10.4
```

<br>

### Setup

#### Linux / Mac
1. Get the _secdrop-cli_ folder from the [SecDrop repository](https://github.com/mfsirilo/PairDrop/tree/master/secdrop-cli)
   ```shell
   git clone --depth 1 https://github.com/mfsirilo/PairDrop.git /tmp/secdrop
   ```
2. Copy it to a folder of your choice e.g. `/usr/share/secdrop-cli/`
   ```shell
   sudo cp -r /tmp/secdrop/secdrop-cli /usr/share/secdrop-cli && rm -rf /tmp/secdrop
   ```
3. Copy the file _.secdrop-cli-config.example_ to _.secdrop-cli-config_
   ```shell
   sudo cp /usr/share/secdrop-cli/.secdrop-cli-config.example /usr/share/secdrop-cli/.secdrop-cli-config
   ```
4. Make the bash file _pairdrop_ executable
   ```shell
   sudo chmod +x /usr/share/secdrop-cli/pairdrop
   ```
5. Add a symlink to /usr/local/bin/ to include _pairdrop_ to _PATH_
   ```shell
   sudo ln -s /usr/share/secdrop-cli/pairdrop /usr/local/bin/pairdrop
   ```

<br>

#### Windows
1. Download the [SecDrop repository as zip](https://github.com/mfsirilo/PairDrop/archive/refs/heads/master.zip) and take the _secdrop-cli_ folder from it
2. Put file in a preferred folder e.g. `C:\Program Files\secdrop-cli`
3. Inside this folder, copy the file _.secdrop-cli-config.example_ to _.secdrop-cli-config_
4. Search for and open `Edit environment variables for your account`
5. Click `Environment Variables…`
6. Under _System Variables_ select `Path` and click _Edit..._
7. Click _New_, insert the preferred folder (`C:\Program Files\secdrop-cli`), click *OK* until all windows are closed
8. Reopen Command prompt window

**Requirements**

As Windows cannot execute bash scripts natively, you need to install [Git Bash](https://gitforwindows.org/).

Then, you can also use secdrop-cli from the default Windows Command Prompt 
by using the shell file instead of the bash file which then itself executes 
_secdrop-cli_ (the bash file) via the Git Bash.
```shell
pairdrop.sh -h
```

<br>

## Send multiple files and directories directly from context menu on Windows

### Registering to open files with SecDrop
It is possible to send multiple files with SecDrop via the context menu by adding secdrop-cli to Windows `Send to` menu:
1. Download the [SecDrop repository as zip](https://github.com/mfsirilo/PairDrop/archive/refs/heads/master.zip) and take the _secdrop-cli_ folder from it
2. Unzip the archive to a folder of your choice e.g. `C:\Program Files\secdrop-cli\`
3. Inside this folder, copy the file _.secdrop-cli-config.example_ to _.secdrop-cli-config_
4. Copy the shortcut _send with SecDrop.lnk_
5. Hit Windows Key+R, type: `shell:sendto` and hit Enter.
6. Paste the copied shortcut into the directory
7. Open the properties window of the shortcut and edit the link field to point to _send-with-secdrop.ps1_ located in the folder you used in step 2: \
   `"C:\Program Files\PowerShell\7\pwsh.exe" -File "C:\Program Files\secdrop-cli\send-with-secdrop.ps1"`
8. You are done! You can now send multiple files and directories directly via SecDrop:

   _context menu_ > _Send to_ > _PairDrop_

##### Requirements
As Windows cannot execute bash scripts natively, you need to install [Git Bash](https://gitforwindows.org/).

<br>

## Send multiple files and directories directly from context menu on Ubuntu using Nautilus

### Registering to open files with SecDrop
It is possible to send multiple files with SecDrop via the context menu by adding secdrop-cli to Nautilus `Scripts` menu:
1. Register _pairdrop_ as executable via [guide above](#linux).
2. Copy the shell file _send-with-secdrop_ to `~/.local/share/nautilus/scripts/` to include it in the context menu
   ```shell
   cp /usr/share/secdrop-cli/send-with-secdrop ~/.local/share/nautilus/scripts/
   ```
3. Make the shell file _send-with-secdrop_ executable
   ```shell
   chmod +x ~/.local/share/nautilus/scripts/send-with-secdrop
   ```
4. You are done! You can now send multiple files and directories directly via SecDrop:

   _context menu_ > _Scripts_ > _send-with-secdrop_

<br>

## File Handling API
The [File Handling API](https://learn.microsoft.com/en-us/microsoft-edge/progressive-web-apps-chromium/how-to/handle-files)
was implemented, but it was removed as default file associations were overwritten ([#17](https://github.com/schlagmichdoch/PairDrop/issues/17),
[#116](https://github.com/schlagmichdoch/PairDrop/issues/116) [#190](https://github.com/schlagmichdoch/PairDrop/issues/190))
and it only worked with explicitly specified file types and couldn't handle directories at all.

[< Back](/README.md)
