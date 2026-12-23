class Target < ISM::Software

    def prepare
        @buildDirectory = true
        super
    end

    def configure
        super

        runMesonCommand(arguments:  "setup --wrap-mode=nofallback                                  \
                                    --reconfigure                           \
                                    #{@buildDirectoryNames["MainBuild"]}    \
                                    --prefix=/usr                           \
                                    --buildtype=release                     \
                                    -Dx11=enabled",
                        path:       sourcePath)
    end

    def build
        super

        runNinjaCommand(path: buildPath)
    end

    def prepareInstallation
        super

        runNinjaCommand(arguments:      "install",
                        path:           buildPath,
                        environment:    {"DESTDIR" => "#{stagedPath}"})
    end

    def install
        super

        if softwareIsInstalled(softwareName: "@GraphicsLibraries-Main:Gtk")
            runGtkUpdateIconCacheCommand(arguments: "-qtf /usr/share/icons/hicolor")
        end

        if softwareIsInstalled(softwareName: "@Utilities-Main:Desktop-File-Utils")
            runUpdateDesktopDatabaseCommand(arguments: "-q")
        end
    end

end
