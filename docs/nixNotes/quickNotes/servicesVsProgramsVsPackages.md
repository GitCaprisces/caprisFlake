environment package
: Installing a package via `environment.systemPackages` simply puts a binary in your PATH that you can run, together with all necessary dependencies, **however, the above doesn't include any configuration.**

programs
: Installing a package via a `programs.package` also offers configuration options. Then, in addition to installing the package, NixOS automatically generates config files and symlinks them in `/etc` or wherever they need to go. **It can also ensure the system is configured properly to run the package.**

services
: they are specifically for programs that are running in the background. Enabled services **will automatically start as the system boots, and will keep running while it's on.**

