(cd fpgui/src && bash build.sh)
fpc -Fu=fpgui/lib/x86_64-linux src/hello.pas
fpc -Fu=src -Fu=fpgui/lib/x86_64-linux tpol.pas
