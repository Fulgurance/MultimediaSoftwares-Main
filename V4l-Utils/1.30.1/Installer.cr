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
                                    -Dgconv=disabled                        \
                                    -Ddoxygen-doc=disabled",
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
