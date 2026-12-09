#include <flutter/dart_project.h>
#include <flutter/flutter_view_controller.h>
#include <windows.h>

#include <algorithm>

#include "flutter_window.h"
#include "utils.h"

int APIENTRY wWinMain(_In_ HINSTANCE instance, _In_opt_ HINSTANCE prev,
                      _In_ wchar_t *command_line, _In_ int show_command) {
  // Attach to console when present (e.g., 'flutter run') or create a
  // new console when running with a debugger.
  if (!::AttachConsole(ATTACH_PARENT_PROCESS) && ::IsDebuggerPresent()) {
    CreateAndAttachConsole();
  }

  // Initialize COM, so that it is available for use in the library and/or
  // plugins.
  ::CoInitializeEx(nullptr, COINIT_APARTMENTTHREADED);

  flutter::DartProject project(L"data");

  std::vector<std::string> command_line_arguments =
      GetCommandLineArguments();
  // From the Run key (see SetLaunchAtLogin in flutter_window.cpp)
  bool at_login = std::find(command_line_arguments.begin(),
                            command_line_arguments.end(),
                            "--login") != command_line_arguments.end();

  // One Sippier per user session. Closing the window only hides it in the
  // tray, so starting Sippier again is how people bring it back; a second
  // one would register the same accounts again (calls ring on both, and
  // both log into the same file). Shows the running one instead.
  HANDLE single = ::CreateMutexW(nullptr, FALSE, L"Local\\dev.codejo.Sippier");
  if (single && ::GetLastError() == ERROR_ALREADY_EXISTS) {
    HWND running = ::FindWindowW(L"FLUTTER_RUNNER_WIN32_WINDOW", L"Sippier");
    if (running && !at_login) {
      DWORD pid = 0;
      ::GetWindowThreadProcessId(running, &pid);
      // lets it come to the front, as this process may
      ::AllowSetForegroundWindow(pid);
      ::PostMessageW(running,
                     ::RegisterWindowMessageW(FlutterWindow::kShowMessageName),
                     0, 0);
    }
    ::CloseHandle(single);
    ::CoUninitialize();
    return EXIT_SUCCESS;
  }

  project.set_dart_entrypoint_arguments(std::move(command_line_arguments));

  FlutterWindow window(project);
  if (at_login) {
    window.StartHidden();
  }
  Win32Window::Point origin(10, 10);
  // the size of the macOS window
  Win32Window::Size size(800, 600);
  if (!window.Create(L"Sippier", origin, size)) {
    return EXIT_FAILURE;
  }
  window.SetQuitOnClose(true);

  ::MSG msg;
  while (::GetMessage(&msg, nullptr, 0, 0)) {
    ::TranslateMessage(&msg);
    ::DispatchMessage(&msg);
  }

  ::CoUninitialize();
  return EXIT_SUCCESS;
}
