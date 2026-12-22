class Target < ISM::Software

    def configure
        super

        runConfigureCommand(arguments:      "--prefix=/usr  \
                                        --disable-libva \
                                        --disable-lua   \
                                        --disable-a52   \
                                        --disable-libplacebo    \
                                        --disable-xcb   \
                                        #{option(name: "Alsa-Lib") ? "--enable-alsa" : "--disable-alsa"}  \
                                        #{option(name: "Qt") ? "--enable-qt" : "--disable-qt"}  \
                                        #{option(name: "Ffmpeg") ? "--enable-avcodec" : "--disable-avcodec"}",
                        path:           buildPath,
                        environment:    {"BUILDCC" => "gcc"})
    end

    def build
        super

        runMakeCommand( path: buildPath,
                    environment: {"BUILDCC" => "gcc"})
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:      "DESTDIR=#{stagedPath} install",
                    path:           buildPath,
                    environment:    {"BUILDCC" => "gcc"})

        if !option(name: "Qt")
            deleteFile(path: "#{stagedPath}/usr/share/applications/vlc.desktop")
        end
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
