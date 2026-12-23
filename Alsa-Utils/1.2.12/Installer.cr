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

        if option(name: "Openrc")
            prepareOpenrcServiceInstallation(   path:   "#{workPath}/Alsasound-Init.d",
                                                name:   "alsasound")
        end
    end

    def install
        super

        runAlsactlCommand(arguments: "-L store")
    end

    def deploy
        if autoDeployServices
            if option(name: "Openrc")
                runRcUpdateCommand(arguments: "add alsasound boot")
            end
        end
    end

end
