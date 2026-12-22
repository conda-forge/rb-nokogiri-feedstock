# mkmf runs every check with DYLD_LIBRARY_PATH=$PREFIX/lib. The conda-forge
# libiconv then shadows the one from macOS, dyld prints messages about missing
# symbols, and mkmf treats any output as a rejected compiler flag.
# The rpath in LDFLAGS makes the variable unnecessary.
require "rbconfig"
RbConfig::CONFIG["LIBPATHENV"] = ""
RbConfig::MAKEFILE_CONFIG["LIBPATHENV"] = ""
