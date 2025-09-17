(cd fpgui/src && bash build.sh)
fpc src/hello.pas
fpc -Fu=src tpol.pas
