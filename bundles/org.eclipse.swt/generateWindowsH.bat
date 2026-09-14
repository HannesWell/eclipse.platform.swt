
set "MSVC_HOME=C:\Program Files\Microsoft Visual Studio\18\Community"
call "%MSVC_HOME%\VC\Auxiliary\Build\vcvarsall.bat" x64

@echo on

jextract --output src-gen\win32 ^
         --include-struct _OSVERSIONINFOW ^
         --include-typedef RTL_OSVERSIONINFOW ^
         --target-package com.microsoft.windows ^
         --header-class-name WdmApi ^
         --include-dir "%INCLUDE%" ^
         "Windows.h"
