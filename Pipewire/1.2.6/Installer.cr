class Target < ISM::Software

    module Default
        Feature = "X11"
        Enabled = "-Dx11=enabled"
        Disabled = "-Dx11=disabled"
        Fixes = "Xfixes"
        FixesEnabled = " -Dx11-xfixes=enabled"
        FixesDisabled = " -Dx11-xfixes=disabled"
    end

    def prepare
        @buildDirectory = true
        super
    rescue ismFailure
        ISM::Error.propagate(ismFailure)
    end

    def configure
        super

        platformOptions = Default::Disabled

        if option(Default::Feature)
            platformOptions = Default::Enabled
        end

        if option(Default::Fixes)
            platformOptions += Default::FixesEnabled
        else
            platformOptions += Default::FixesDisabled
        end

        runMesonCommand(arguments:  "setup                                  \
                                    --reconfigure                           \
                                    #{@buildDirectoryNames["MainBuild"]}    \
                                    --prefix=/usr                           \
                                    #{platformOptions}                      \
                                    --buildtype=release                     \
                                    -Dsession-managers=\"[]\"",
                        path:       mainWorkDirectoryPath)
    rescue ismFailure
        ISM::Error.propagate(ismFailure)
    end

    def build
        super

        runNinjaCommand(path: buildDirectoryPath)
    rescue ismFailure
        ISM::Error.propagate(ismFailure)
    end

    def prepareInstallation
        super

        runNinjaCommand(arguments:      "install",
                        path:           buildDirectoryPath,
                        environment:    {"DESTDIR" => "#{builtSoftwareDirectoryPath}#{rootPath}"})
    rescue ismFailure
        ISM::Error.propagate(ismFailure)
    end

end
