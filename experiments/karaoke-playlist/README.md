# Karaoke Playlist iXML Experiment

Status: Semi-working (2025-08-07).

## Table of contents
1. [Summary](#summary)
1. [History](#history)
1. [Dependencies](#dependencies)
1. [Run in Browser](#how-to-run)
1. [Challenge](#challenge)

## Summary <a id="summary"></a>

Convert the text copied from a karaoke playlist PDF to XML using iXML and then use that to create a Spotify playlist.
    
## How to Run <a id="how-to-run"></a>

_Calabash:_
```
java -cp /path/to/xml-calabash-3/lib/*:/path/to/xml-calabash-3/xmlcalabash-app-*.jar /
	com.xmlcalabash.app.Main /
	--configuration:configs/calabash.xml /
	--input:source=test/data/input/2024-07/song_list.txt /
    --input:bug-fixes=test/data/input/2024-07/bug_fixes.xml /	
	--output:result=results/output.xml /
	karaoke_txt2spotify.xpl	
```

_Morgana:_
```
java -cp /path/to/morgana-xproc-IIIse/MorganaXProc-IIIse.jar:/path/to/morgana-xproc-IIIse//MorganaXProc-IIIse_lib/*:/path/to/nine-ml/coffeepot/coffeepot-*.jar /
	com.xml_project.morganaxproc3.XProcEngine /
	-config=configs/morgana.xml /
	karaoke_txt2spotify.xpl /
	-input:source:test/data/input/2024-07/song_list.txt /
    -input:bug-fixes:test/data/input/2024-07/bug_fixes.xml /	
	-output:result=results/output.xml /
```

## Dependencies

* XML Calabash 3

or

* Morgana XProc IIIse
* NineML CoffeePot

_The binary distribution of XML Calabash 3 includes NineML CoffeePot._