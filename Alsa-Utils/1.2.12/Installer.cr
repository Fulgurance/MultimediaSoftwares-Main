class Target < ISM::Software

    def prepare
        super

        runAutoreconfCommand(   arguments: "-fiv",
                                path: buildPath)
    end

    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--disable-alsaconf \
                                 --disable-bat       \
                                 --disable-xmlto     \
                                 --with-curses=ncursesw",
                     path: buildPath)
    end

    def build
        super

        runMakeCommand(path: buildPath)
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       buildPath)

    end

end
