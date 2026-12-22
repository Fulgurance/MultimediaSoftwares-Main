class Target < ISM::Software

    def configure
        super

        runConfigureCommand(arguments:  "--prefix=/usr                                          \
                                    --enable-gpl                                            \
                                    --enable-version3                                       \
                                    --enable-nonfree                                        \
                                    --disable-static                                        \
                                    --enable-shared                                         \
                                    --disable-debug                                         \
                                    #{option(name: "Libaom") ? "--enable-libaom" : ""}            \
                                    #{option(name: "Libass") ? "--enable-libass" : ""}            \
                                    #{option(name: "Fdk-Aac") ? "--enable-libfdk-aac" : ""}       \
                                    #{option(name: "FreeType") ? "--enable-libfreetype " : ""}    \
                                    #{option(name: "Lame") ? "--enable-libmp3lame" : ""}          \
                                    #{option(name: "Opus") ? "--enable-libopus" : ""}             \
                                    #{option(name: "Libtheora") ? "--enable-libtheora" : ""}      \
                                    #{option(name: "Libvorbis") ? "--enable-libvorbis" : ""}      \
                                    #{option(name: "Libvpx") ? "--enable-libvpx" : ""}            \
                                    #{option(name: "X264") ? "--enable-libx264" : ""}             \
                                    #{option(name: "X265") ? "--enable-libx265" : ""}             \
                                    --enable-openssl                                        \
                                    --docdir=/usr/share/doc/#{versionName}",
                        path:       buildPath)
    end

    def build
        super

        runMakeCommand(path: buildPath)

        runGccCommand(source: "tools/qt-faststart.c", output: "tools/qt-faststart", type: :build)
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       buildPath)

        createDirectory(path: "#{stagedPath}usr/bin")

        copyFile(   path: "#{buildPath}tools/qt-faststart",
                    targetPath: "#{stagedPath}usr/bin/qt-faststart")
    end

end
