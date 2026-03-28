project('myproject', 'c',
    version: '0.1.0',
    default_options: [
        'c_std=c11',
        'warning_level=3',
        'werror=true',
        'b_sanitize=address,undefined',
        'b_lundef=false',
    ],
    meson_version: '>= 1.0'
)

cc = meson.get_compiler('c')

# Compiler flags — security + diagnostics
add_project_arguments(
    cc.get_supported_arguments([
        '-Wformat=2',
        '-Wformat-security',
        '-Wconversion',
        '-Wsign-conversion',
        '-Wshadow',
        '-Wstrict-prototypes',
        '-Wmissing-prototypes',
        '-Wnull-dereference',
        '-Wdouble-promotion',
        '-Wwrite-strings',
        '-Wcast-qual',
        '-Wswitch-enum',
        '-Wundef',
        '-fno-common',
        '-fstack-protector-strong',
        '-D_FORTIFY_SOURCE=2',
    ]),
    language: 'c'
)

subdir('src')
subdir('tests')
