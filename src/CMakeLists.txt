add_subdirectory(core)
add_subdirectory(hrm)
add_subdirectory(vulkan)
add_subdirectory(self_mod)
add_subdirectory(system)
add_subdirectory(training)
add_subdirectory(utils)
add_subdirectory(physics)
add_subdirectory(cad)

# Main Vulkan test executable
add_executable(nyx_vulkan main/main.cpp)
target_link_libraries(nyx_vulkan PRIVATE utils core hrm vulkan self_mod system Vulkan::Vulkan)
target_compile_definitions(nyx_vulkan PRIVATE PORTABLE_BUILD)
if(WIN32)
    target_link_libraries(nyx_vulkan PRIVATE ws2_32 iphlpapi pdh)
    if(MINGW)
        target_link_libraries(nyx_vulkan PRIVATE stdc++fs)
    endif()
elseif(UNIX)
    target_link_libraries(nyx_vulkan PRIVATE pthread dl)
endif()

add_custom_command(TARGET nyx_vulkan POST_BUILD
    COMMAND ${CMAKE_COMMAND} -E make_directory $<TARGET_FILE_DIR:nyx_vulkan>/shaders
    COMMAND ${CMAKE_COMMAND} -E copy_if_different ${CMAKE_BINARY_DIR}/shaders/attention.spv $<TARGET_FILE_DIR:nyx_vulkan>/shaders/attention.spv
    COMMAND ${CMAKE_COMMAND} -E copy_if_different ${CMAKE_BINARY_DIR}/shaders/embedding.spv $<TARGET_FILE_DIR:nyx_vulkan>/shaders/embedding.spv
    COMMAND ${CMAKE_COMMAND} -E copy_if_different ${CMAKE_BINARY_DIR}/shaders/linear.spv $<TARGET_FILE_DIR:nyx_vulkan>/shaders/linear.spv
    COMMAND ${CMAKE_COMMAND} -E copy_if_different ${CMAKE_BINARY_DIR}/shaders/rms_norm.spv $<TARGET_FILE_DIR:nyx_vulkan>/shaders/rms_norm.spv
    COMMAND ${CMAKE_COMMAND} -E copy_if_different ${CMAKE_BINARY_DIR}/shaders/swiglu.spv $<TARGET_FILE_DIR:nyx_vulkan>/shaders/swiglu.spv
    COMMAND ${CMAKE_COMMAND} -E copy_if_different ${CMAKE_BINARY_DIR}/shaders/linear_backward.spv $<TARGET_FILE_DIR:nyx_vulkan>/shaders/linear_backward.spv
    COMMAND ${CMAKE_COMMAND} -E copy_if_different ${CMAKE_BINARY_DIR}/shaders/adam_optimizer.spv $<TARGET_FILE_DIR:nyx_vulkan>/shaders/adam_optimizer.spv
    COMMAND ${CMAKE_COMMAND} -E copy_if_different ${CMAKE_BINARY_DIR}/shaders/cross_entropy_loss.spv $<TARGET_FILE_DIR:nyx_vulkan>/shaders/cross_entropy_loss.spv
    COMMAND ${CMAKE_COMMAND} -E copy_if_different ${CMAKE_BINARY_DIR}/shaders/gradient_accumulation.spv $<TARGET_FILE_DIR:nyx_vulkan>/shaders/gradient_accumulation.spv
    COMMAND ${CMAKE_COMMAND} -E copy_if_different ${CMAKE_BINARY_DIR}/shaders/rope.spv $<TARGET_FILE_DIR:nyx_vulkan>/shaders/rope.spv
)

add_dependencies(nyx_vulkan compile_shaders)

# Nyx system executable with CLI and GUI
add_executable(nyx_system main/hrm_main.cpp main/hrm_cli.cpp main/hrm_gui.cpp)
target_link_libraries(nyx_system PRIVATE utils core hrm vulkan self_mod system training physics cad Vulkan::Vulkan)
target_compile_definitions(nyx_system PRIVATE PORTABLE_BUILD)
if(WIN32)
    target_link_libraries(nyx_system PRIVATE ws2_32 iphlpapi pdh)
    if(MINGW)
        target_link_libraries(nyx_system PRIVATE stdc++fs)
    endif()
elseif(UNIX)
    target_link_libraries(nyx_system PRIVATE pthread dl)
endif()

# Qt GUI Application
if(NOT NO_GUI)
add_executable(nyx_gui main/nyx_gui_main.cpp)
target_link_libraries(nyx_gui PRIVATE ${QT_LIBRARIES} utils core hrm self_mod system training physics cad vulkan Vulkan::Vulkan)
target_compile_definitions(nyx_gui PRIVATE PORTABLE_BUILD)
if(WIN32)
    target_link_libraries(nyx_gui PRIVATE ws2_32 iphlpapi pdh)
    if(MINGW)
        target_link_libraries(nyx_gui PRIVATE stdc++fs)
    endif()
elseif(UNIX)
    target_link_libraries(nyx_gui PRIVATE pthread dl)
endif()

if(WIN32 AND MINGW)
add_custom_command(TARGET nyx_gui POST_BUILD
    COMMAND ${CMAKE_COMMAND} -E copy_if_different C:/msys64/mingw64/bin/libgcc_s_seh-1.dll $<TARGET_FILE_DIR:nyx_gui>
    COMMAND ${CMAKE_COMMAND} -E copy_if_different C:/msys64/mingw64/bin/libstdc++-6.dll $<TARGET_FILE_DIR:nyx_gui>
    COMMAND ${CMAKE_COMMAND} -E copy_if_different C:/msys64/mingw64/bin/libwinpthread-1.dll $<TARGET_FILE_DIR:nyx_gui>
    COMMAND ${CMAKE_COMMAND} -E copy_if_different C:/msys64/mingw64/bin/libspdlog-1.15.dll $<TARGET_FILE_DIR:nyx_gui>
    COMMAND ${CMAKE_COMMAND} -E copy_if_different C:/msys64/mingw64/bin/libfmt-12.dll $<TARGET_FILE_DIR:nyx_gui>
    COMMAND ${CMAKE_COMMAND} -E copy_if_different C:/Windows/System32/vulkan-1.dll $<TARGET_FILE_DIR:nyx_gui>
    COMMAND ${CMAKE_COMMAND} -E make_directory $<TARGET_FILE_DIR:nyx_gui>/shaders
    COMMAND ${CMAKE_COMMAND} -E copy_if_different ${CMAKE_BINARY_DIR}/shaders/attention.spv $<TARGET_FILE_DIR:nyx_gui>/shaders/attention.spv
    COMMAND ${CMAKE_COMMAND} -E copy_if_different ${CMAKE_BINARY_DIR}/shaders/embedding.spv $<TARGET_FILE_DIR:nyx_gui>/shaders/embedding.spv
    COMMAND ${CMAKE_COMMAND} -E copy_if_different ${CMAKE_BINARY_DIR}/shaders/linear.spv $<TARGET_FILE_DIR:nyx_gui>/shaders/linear.spv
    COMMAND ${CMAKE_COMMAND} -E copy_if_different ${CMAKE_BINARY_DIR}/shaders/rms_norm.spv $<TARGET_FILE_DIR:nyx_gui>/shaders/rms_norm.spv
    COMMAND ${CMAKE_COMMAND} -E copy_if_different ${CMAKE_BINARY_DIR}/shaders/swiglu.spv $<TARGET_FILE_DIR:nyx_gui>/shaders/swiglu.spv
)
endif()
endif()

# Copy MinGW, dependency, and Vulkan DLLs for Windows portability
if(WIN32 AND MINGW)
add_custom_command(TARGET nyx_system POST_BUILD
        COMMAND ${CMAKE_COMMAND} -E copy_if_different C:/msys64/mingw64/bin/libgcc_s_seh-1.dll $<TARGET_FILE_DIR:nyx_system>
        COMMAND ${CMAKE_COMMAND} -E copy_if_different C:/msys64/mingw64/bin/libstdc++-6.dll $<TARGET_FILE_DIR:nyx_system>
        COMMAND ${CMAKE_COMMAND} -E copy_if_different C:/msys64/mingw64/bin/libwinpthread-1.dll $<TARGET_FILE_DIR:nyx_system>
        COMMAND ${CMAKE_COMMAND} -E copy_if_different C:/msys64/mingw64/bin/libspdlog-1.15.dll $<TARGET_FILE_DIR:nyx_system>
        COMMAND ${CMAKE_COMMAND} -E copy_if_different C:/msys64/mingw64/bin/libfmt-12.dll $<TARGET_FILE_DIR:nyx_system>
        COMMAND ${CMAKE_COMMAND} -E copy_if_different C:/Windows/System32/vulkan-1.dll $<TARGET_FILE_DIR:nyx_system>
        COMMAND ${CMAKE_COMMAND} -E make_directory $<TARGET_FILE_DIR:nyx_system>/shaders
        COMMAND ${CMAKE_COMMAND} -E copy_if_different ${CMAKE_BINARY_DIR}/shaders/attention.spv $<TARGET_FILE_DIR:nyx_system>/shaders/attention.spv
        COMMAND ${CMAKE_COMMAND} -E copy_if_different ${CMAKE_BINARY_DIR}/shaders/embedding.spv $<TARGET_FILE_DIR:nyx_system>/shaders/embedding.spv
        COMMAND ${CMAKE_COMMAND} -E copy_if_different ${CMAKE_BINARY_DIR}/shaders/linear.spv $<TARGET_FILE_DIR:nyx_system>/shaders/linear.spv
        COMMAND ${CMAKE_COMMAND} -E copy_if_different ${CMAKE_BINARY_DIR}/shaders/rms_norm.spv $<TARGET_FILE_DIR:nyx_system>/shaders/rms_norm.spv
        COMMAND ${CMAKE_COMMAND} -E copy_if_different ${CMAKE_BINARY_DIR}/shaders/swiglu.spv $<TARGET_FILE_DIR:nyx_system>/shaders/swiglu.spv
    )
endif()



# Evaluation tool
add_executable(evaluate evaluate.cpp)
target_link_libraries(evaluate PRIVATE utils core hrm vulkan self_mod system training Vulkan::Vulkan)
target_compile_definitions(evaluate PRIVATE PORTABLE_BUILD)
if(WIN32)
    target_link_libraries(evaluate PRIVATE ws2_32 iphlpapi pdh)
    if(MINGW)
        target_link_libraries(evaluate PRIVATE stdc++fs)
    endif()
elseif(UNIX)
    target_link_libraries(evaluate PRIVATE pthread dl)
endif()

# Copy MinGW, dependency, and Vulkan DLLs for Windows portability
if(WIN32 AND MINGW)
    add_custom_command(TARGET evaluate POST_BUILD
        COMMAND ${CMAKE_COMMAND} -E copy_if_different C:/msys64/mingw64/bin/libgcc_s_seh-1.dll $<TARGET_FILE_DIR:evaluate>
        COMMAND ${CMAKE_COMMAND} -E copy_if_different C:/msys64/mingw64/bin/libstdc++-6.dll $<TARGET_FILE_DIR:evaluate>
        COMMAND ${CMAKE_COMMAND} -E copy_if_different C:/msys64/mingw64/bin/libwinpthread-1.dll $<TARGET_FILE_DIR:evaluate>
        COMMAND ${CMAKE_COMMAND} -E copy_if_different C:/msys64/mingw64/bin/libspdlog-1.15.dll $<TARGET_FILE_DIR:evaluate>
        COMMAND ${CMAKE_COMMAND} -E copy_if_different C:/msys64/mingw64/bin/libfmt-12.dll $<TARGET_FILE_DIR:evaluate>
        COMMAND ${CMAKE_COMMAND} -E copy_if_different C:/Windows/System32/vulkan-1.dll $<TARGET_FILE_DIR:evaluate>
        COMMAND ${CMAKE_COMMAND} -E make_directory $<TARGET_FILE_DIR:evaluate>/shaders
        COMMAND ${CMAKE_COMMAND} -E copy_if_different ${CMAKE_BINARY_DIR}/shaders/attention.spv $<TARGET_FILE_DIR:evaluate>/shaders/attention.spv
        COMMAND ${CMAKE_COMMAND} -E copy_if_different ${CMAKE_BINARY_DIR}/shaders/embedding.spv $<TARGET_FILE_DIR:evaluate>/shaders/embedding.spv
        COMMAND ${CMAKE_COMMAND} -E copy_if_different ${CMAKE_BINARY_DIR}/shaders/linear.spv $<TARGET_FILE_DIR:evaluate>/shaders/linear.spv
        COMMAND ${CMAKE_COMMAND} -E copy_if_different ${CMAKE_BINARY_DIR}/shaders/rms_norm.spv $<TARGET_FILE_DIR:evaluate>/shaders/rms_norm.spv
        COMMAND ${CMAKE_COMMAND} -E copy_if_different ${CMAKE_BINARY_DIR}/shaders/swiglu.spv $<TARGET_FILE_DIR:evaluate>/shaders/swiglu.spv
    )
endif()

# Test data generation tool
add_executable(generate_test_data generate_test_data.cpp)
target_link_libraries(generate_test_data PRIVATE core Vulkan::Vulkan)
target_compile_definitions(generate_test_data PRIVATE PORTABLE_BUILD)
if(WIN32)
    target_link_libraries(generate_test_data PRIVATE ws2_32 iphlpapi pdh)
    if(MINGW)
        target_link_libraries(generate_test_data PRIVATE stdc++fs)
    endif()
elseif(UNIX)
    target_link_libraries(generate_test_data PRIVATE pthread dl)
endif()

# Copy MinGW, dependency, and Vulkan DLLs for Windows portability
if(WIN32 AND MINGW)
    add_custom_command(TARGET generate_test_data POST_BUILD
        COMMAND ${CMAKE_COMMAND} -E copy_if_different C:/msys64/mingw64/bin/libgcc_s_seh-1.dll $<TARGET_FILE_DIR:generate_test_data>
        COMMAND ${CMAKE_COMMAND} -E copy_if_different C:/msys64/mingw64/bin/libstdc++-6.dll $<TARGET_FILE_DIR:generate_test_data>
        COMMAND ${CMAKE_COMMAND} -E copy_if_different C:/msys64/mingw64/bin/libwinpthread-1.dll $<TARGET_FILE_DIR:generate_test_data>
        COMMAND ${CMAKE_COMMAND} -E copy_if_different C:/msys64/mingw64/bin/libspdlog-1.15.dll $<TARGET_FILE_DIR:generate_test_data>
        COMMAND ${CMAKE_COMMAND} -E copy_if_different C:/msys64/mingw64/bin/libfmt-12.dll $<TARGET_FILE_DIR:generate_test_data>
        COMMAND ${CMAKE_COMMAND} -E copy_if_different C:/Windows/System32/vulkan-1.dll $<TARGET_FILE_DIR:generate_test_data>
        COMMAND ${CMAKE_COMMAND} -E make_directory $<TARGET_FILE_DIR:generate_test_data>/shaders
        COMMAND ${CMAKE_COMMAND} -E copy_if_different ${CMAKE_BINARY_DIR}/shaders/linear.spv $<TARGET_FILE_DIR:generate_test_data>/shaders/linear.spv
    )
endif()

# ARC evaluation tool
add_executable(arc_eval arc_eval.cpp)
target_link_libraries(arc_eval PRIVATE utils core Vulkan::Vulkan)
target_compile_definitions(arc_eval PRIVATE PORTABLE_BUILD)
if(WIN32)
    target_link_libraries(arc_eval PRIVATE ws2_32 iphlpapi pdh)
    if(MINGW)
        target_link_libraries(arc_eval PRIVATE stdc++fs)
    endif()
elseif(UNIX)
    target_link_libraries(arc_eval PRIVATE pthread dl)
endif()

# Copy MinGW, dependency, and Vulkan DLLs for Windows portability
if(WIN32 AND MINGW)
    add_custom_command(TARGET arc_eval POST_BUILD
        COMMAND ${CMAKE_COMMAND} -E copy_if_different C:/msys64/mingw64/bin/libgcc_s_seh-1.dll $<TARGET_FILE_DIR:arc_eval>
        COMMAND ${CMAKE_COMMAND} -E copy_if_different C:/msys64/mingw64/bin/libstdc++-6.dll $<TARGET_FILE_DIR:arc_eval>
        COMMAND ${CMAKE_COMMAND} -E copy_if_different C:/msys64/mingw64/bin/libwinpthread-1.dll $<TARGET_FILE_DIR:arc_eval>
        COMMAND ${CMAKE_COMMAND} -E copy_if_different C:/msys64/mingw64/bin/libspdlog-1.15.dll $<TARGET_FILE_DIR:arc_eval>
        COMMAND ${CMAKE_COMMAND} -E copy_if_different C:/msys64/mingw64/bin/libfmt-12.dll $<TARGET_FILE_DIR:arc_eval>
        COMMAND ${CMAKE_COMMAND} -E copy_if_different C:/Windows/System32/vulkan-1.dll $<TARGET_FILE_DIR:arc_eval>
        COMMAND ${CMAKE_COMMAND} -E make_directory $<TARGET_FILE_DIR:arc_eval>/shaders
        COMMAND ${CMAKE_COMMAND} -E copy_if_different ${CMAKE_BINARY_DIR}/shaders/linear.spv $<TARGET_FILE_DIR:arc_eval>/shaders/linear.spv
    )
endif()

# Copy assets to build directory for portable GUI deployment
add_custom_command(TARGET nyx_system POST_BUILD
    COMMAND ${CMAKE_COMMAND} -E make_directory $<TARGET_FILE_DIR:nyx_system>/assets
    COMMAND ${CMAKE_COMMAND} -E copy_directory ${CMAKE_SOURCE_DIR}/assets $<TARGET_FILE_DIR:nyx_system>/assets
)
