# Apply TBB patches that are not already present. A re-run after a partial
# build must not fail on a hunk that landed last time.
if(NOT DEFINED SRC)
    message(FATAL_ERROR "SRC is required")
endif()
set(_patches
    "${CMAKE_CURRENT_LIST_DIR}/0001-gcc15-strict-ansi.patch"
    "${CMAKE_CURRENT_LIST_DIR}/0002-tbbbind-msvc-guard.patch"
)
foreach(_patch IN LISTS _patches)
    execute_process(
        COMMAND git apply --check --ignore-space-change --whitespace=fix "${_patch}"
        WORKING_DIRECTORY "${SRC}"
        RESULT_VARIABLE _rc
        OUTPUT_QUIET ERROR_QUIET
    )
    if(_rc EQUAL 0)
        execute_process(
            COMMAND git apply --verbose --ignore-space-change --whitespace=fix "${_patch}"
            WORKING_DIRECTORY "${SRC}"
            RESULT_VARIABLE _rc
        )
        if(NOT _rc EQUAL 0)
            message(FATAL_ERROR "Failed to apply ${_patch}")
        endif()
    endif()
endforeach()