class Target < ISM::Software

    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr  \
                                 --disable-libva \
                                 --disable-lua   \
                                 --disable-a52   \
                                 --disable-libplacebo    \
                                 --disable-xcb   \
                                 #{option(name: "Alsa-Lib") ? "--enable-alsa" : "--disable-alsa"}  \
                                 #{option(name: "Qt") ? "--enable-qt" : "--disable-qt"}  \
                                 #{option(name: "Ffmpeg") ? "--enable-avcodec" : "--disable-avcodec"}",
                     path: inSourceBuildPath,
                     environment: {"BUILDCC" => "gcc"})
    end

    def build
        super

        runMakeCommand( path: inSourceBuildPath,
                    environment: {"BUILDCC" => "gcc"})
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:      "DESTDIR=#{stagedPath} install",
                    path:           inSourceBuildPath,
                    environment:    {"BUILDCC" => "gcc"})

        if !option(name: "Qt")
            deleteFile(path: "#{stagedPath}/usr/share/applications/vlc.desktop")
        end
    end

end
