# diskspace-monitor

PowerShell-Script zur Überwachung des Festplattenspeichers auf lokalen Partitionen.

## Get-DiskSpace.ps1

Liest die Speicherinfos aller lokalen Laufwerke (FileSystem-Provider) aus und gibt eine formatierte Tabelle mit Gesamt-, belegtem und freiem Speicher sowie der prozentualen Auslastung aus.

### Voraussetzungen

- Windows PowerShell 5.1 oder höher

### Verwendung

```powershell
.\Get-DiskSpace.ps1
```

Beispielausgabe:

```
Drive Total (GB) Used (GB) Free (GB) Usage %
----- ---------- --------- --------- -------
C:\       475,72    312,45    163,27  65,7 %
D:\       931,51    104,80    826,71  11,3 %
```
