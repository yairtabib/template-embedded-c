# Sanitizers.cmake — ASan + UBSan flags for Debug builds
# Usage: include(Sanitizers) then call target_enable_sanitizers(my_target)

option(ENABLE_ASAN "Enable AddressSanitizer" OFF)
option(ENABLE_UBSAN "Enable UndefinedBehaviorSanitizer" OFF)
option(ENABLE_TSAN "Enable ThreadSanitizer (mutually exclusive with ASan)" OFF)

function(target_enable_sanitizers target)
    if(ENABLE_ASAN OR ENABLE_SANITIZERS)
        target_compile_options(${target} PRIVATE
            -fsanitize=address,undefined
            -fno-sanitize-recover=all
            -fno-omit-frame-pointer
            -g -O1
        )
        target_link_options(${target} PRIVATE
            -fsanitize=address,undefined
        )
    elseif(ENABLE_TSAN)
        target_compile_options(${target} PRIVATE
            -fsanitize=thread
            -fno-sanitize-recover=all
            -fno-omit-frame-pointer
            -g -O1
        )
        target_link_options(${target} PRIVATE
            -fsanitize=thread
        )
    endif()

    target_compile_options(${target} PRIVATE
        -Wall -Wextra -Werror -Wpedantic
        -Wformat=2 -Wformat-security
        -Wconversion -Wsign-conversion
        -Wshadow -Wstrict-prototypes
        -Wmissing-prototypes
        -Wnull-dereference
        -Wdouble-promotion
        -Wwrite-strings -Wcast-qual
        -Wswitch-enum -Wundef
        -fno-common
        -fstack-protector-strong
    )
endfunction()
