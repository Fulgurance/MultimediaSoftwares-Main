class Target < ISM::Software

    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr      \
                                 --sysconfdir=/etc   \
                                 --disable-static",
                     path: inSourceBuildPath)
    end

    def build
        super

        runMakeCommand( path: inSourceBuildPath)
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:      "DESTDIR=#{stagedPath} install",
                    path:           inSourceBuildPath)

        if !option(name: "Qv4l2")
            deleteFile(path: "#{stagedPath}/usr/bin/qv4l2")
            deleteFile(path: "#{stagedPath}/usr/share/applications/qv4l2.desktop")
        end

        if !option(name: "Qvidcap")
            deleteFile(path: "#{stagedPath}/usr/bin/qvidcap")
            deleteFile(path: "#{stagedPath}/usr/share/applications/qvidcap.desktop")
        end
    end

end
