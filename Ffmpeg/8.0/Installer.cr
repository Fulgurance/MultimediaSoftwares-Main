class Target < ISM::Software

    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr                                          \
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
                                 #{option(name: "Opencl-Headers") ? "--enable-opencl" : ""}    \
                                 #{option(name: "Mesa") ? "--enable-opencl" : ""}              \
                                 #{option(name: "Nv-Codec-Headers") ? "--enable-nvdec" : ""}   \
                                 #{option(name: "Opencl-Headers") ? "--enable-nvenc" : ""}     \
                                 --enable-openssl                                        \
                                 #{option(name: "Nasm") || option(name: "Yasm") ? "--enable-asm" : "--disable-asm"}  \
                                 --disable-doc",
                     path: inSourceBuildPath)
    end

    def build
        super

        runMakeCommand(path: inSourceBuildPath)

        compileCSource(source: "tools/qt-faststart.c", output: "tools/qt-faststart", type: :build)
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       inSourceBuildPath)

        createDirectory(path: "#{stagedPath}usr/bin")

        copyFile(   path: "#{inSourceBuildPath}/tools/qt-faststart",
                    targetPath: "#{stagedPath}usr/bin/qt-faststart")
    end

end
