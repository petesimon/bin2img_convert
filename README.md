## bin2img_convert script for Linux (bash) and for Windows (PowerShell)
All credit goes to [Mr. Richard Bullington-McGuire's blog ](https://web.archive.org/web/20260531062244/https://obscurerichard.wordpress.com/2021/02/13/reading-images-created-with-imageusb-on-windows-via-linux/)

Common raw disk images in "img" format can be opened and extracted in several programs such as 7zip, PowerIso and DiskGenius. The img file could also be mounted as a virtual drive when using the proper programs such as OSFMount or Daemon-Tools. For years, I have wanted to be able to also open or mount disk images in "bin" format which were created in the program ImageUSB by OSForensics (Passmark). But I could not because that "bin" image has an extra 512 bytes at the beginning of the file. I followed Mr. Bullington-McGuire's advice to convert the bin to img using his method and I made scripts to do it.

### Linux - bash
`bin2img_convert file.bin` and change file.bin to the file that you have. If no file name is given, the script will tell you to do so.

### Windows 10/11 - PowerShell
* Must first open an empty PowerShell terminal and manually execute this command to allow scripts to run. After you do that, then exit or close the PowerShell terminal.

__`Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser`__

After you manually execute `Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser` in a PowerShell terminal, you can use a mouse to double-click on the script ps1 file. The ps1 script will prompt you to type in a file name.

Screenshot of ImageUSB in Windows 7/8/10/11
![ImageUSB](https://raw.githubusercontent.com/petesimon/bin2img_convert/refs/heads/main/imageusb-screenshot.png)
