class Target < ISM::Software

    def prepare
        super

        runAutoreconfCommand(   arguments: "-fiv",
                                path: sourcePath)
    end

    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--disable-alsaconf \
                                 --disable-bat       \
                                 --disable-xmlto     \
                                 --with-curses=ncursesw",
                     path: inSourceBuildPath)
    end

    def build
        super

        runMakeCommand(path: inSourceBuildPath)
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       inSourceBuildPath)

    end

end
