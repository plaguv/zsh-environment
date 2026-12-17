# System login profiles (e.g. macOS path_helper) may reorder PATH after .zshenv.
# The unique path array keeps only the first occurrence of each directory.
path=("$XDG_BIN_HOME" "${path[@]}")
