{
  pkgs,
  ...
}:

{
  programs.zellij = {
    enable = true;

    config = {
      show_startup_tips = false;

      keybinds = {
        clear-defaults = true;

        locked = {
          bind = [
            { key = "Ctrl g"; action = { SwitchToMode = "normal"; }; }
          ];
        };

        pane = {
          bind = [
            { key = "left"; action = { MoveFocus = "left"; }; }
            { key = "down"; action = { MoveFocus = "down"; }; }
            { key = "up"; action = { MoveFocus = "up"; }; }
            { key = "right"; action = { MoveFocus = "right"; }; }
            { key = "c"; action = [ { SwitchToMode = "renamepane"; } { PaneNameInput = 0; } ]; }
            { key = "d"; action = [ { NewPane = "down"; } { SwitchToMode = "normal"; } ]; }
            { key = "e"; action = [ { TogglePaneEmbedOrFloating = null; } { SwitchToMode = "normal"; } ]; }
            { key = "f"; action = [ { ToggleFocusFullscreen = null; } { SwitchToMode = "normal"; } ]; }
            { key = "h"; action = { MoveFocus = "left"; }; }
            { key = "j"; action = { MoveFocus = "down"; }; }
            { key = "k"; action = { MoveFocus = "up"; }; }
            { key = "l"; action = { MoveFocus = "right"; }; }
            { key = "n"; action = [ { NewPane = null; } { SwitchToMode = "normal"; } ]; }
            { key = "p"; action = { SwitchFocus = null; }; }
            { key = "Ctrl p"; action = { SwitchToMode = "normal"; }; }
            { key = "r"; action = [ { NewPane = "right"; } { SwitchToMode = "normal"; } ]; }
            { key = "w"; action = [ { ToggleFloatingPanes = null; } { SwitchToMode = "normal"; } ]; }
            { key = "z"; action = [ { TogglePaneFrames = null; } { SwitchToMode = "normal"; } ]; }
          ];
        };

        tab = {
          bind = [
            { key = "left"; action = { GoToPreviousTab = null; }; }
            { key = "down"; action = { GoToNextTab = null; }; }
            { key = "up"; action = { GoToPreviousTab = null; }; }
            { key = "right"; action = { GoToNextTab = null; }; }
            { key = "1"; action = [ { GoToTab = 1; } { SwitchToMode = "normal"; } ]; }
            { key = "2"; action = [ { GoToTab = 2; } { SwitchToMode = "normal"; } ]; }
            { key = "3"; action = [ { GoToTab = 3; } { SwitchToMode = "normal"; } ]; }
            { key = "4"; action = [ { GoToTab = 4; } { SwitchToMode = "normal"; } ]; }
            { key = "5"; action = [ { GoToTab = 5; } { SwitchToMode = "normal"; } ]; }
            { key = "6"; action = [ { GoToTab = 6; } { SwitchToMode = "normal"; } ]; }
            { key = "7"; action = [ { GoToTab = 7; } { SwitchToMode = "normal"; } ]; }
            { key = "8"; action = [ { GoToTab = 8; } { SwitchToMode = "normal"; } ]; }
            { key = "9"; action = [ { GoToTab = 9; } { SwitchToMode = "normal"; } ]; }
            { key = "["; action = [ { BreakPaneLeft = null; } { SwitchToMode = "normal"; } ]; }
            { key = "]"; action = [ { BreakPaneRight = null; } { SwitchToMode = "normal"; } ]; }
            { key = "b"; action = [ { BreakPane = null; } { SwitchToMode = "normal"; } ]; }
            { key = "h"; action = { GoToPreviousTab = null; }; }
            { key = "j"; action = { GoToNextTab = null; }; }
            { key = "k"; action = { GoToPreviousTab = null; }; }
            { key = "l"; action = { GoToNextTab = null; }; }
            { key = "n"; action = [ { NewTab = null; } { SwitchToMode = "normal"; } ]; }
            { key = "r"; action = [ { SwitchToMode = "renametab"; } { TabNameInput = 0; } ]; }
            { key = "s"; action = [ { ToggleActiveSyncTab = null; } { SwitchToMode = "normal"; } ]; }
            { key = "Ctrl t"; action = { SwitchToMode = "normal"; }; }
            { key = "x"; action = [ { CloseTab = null; } { SwitchToMode = "normal"; } ]; }
            { key = "tab"; action = { ToggleTab = null; }; }
          ];
        };

        resize = {
          bind = [
            { key = "left"; action = { Resize = "Increase left"; }; }
            { key = "down"; action = { Resize = "Increase down"; }; }
            { key = "up"; action = { Resize = "Increase up"; }; }
            { key = "right"; action = { Resize = "Increase right"; }; }
            { key = "+"; action = { Resize = "Increase"; }; }
            { key = "-"; action = { Resize = "Decrease"; }; }
            { key = "="; action = { Resize = "Increase"; }; }
            { key = "H"; action = { Resize = "Decrease left"; }; }
            { key = "J"; action = { Resize = "Decrease down"; }; }
            { key = "K"; action = { Resize = "Decrease up"; }; }
            { key = "L"; action = { Resize = "Decrease right"; }; }
            { key = "h"; action = { Resize = "Increase left"; }; }
            { key = "j"; action = { Resize = "Increase down"; }; }
            { key = "k"; action = { Resize = "Increase up"; }; }
            { key = "l"; action = { Resize = "Increase right"; }; }
            { key = "Ctrl n"; action = { SwitchToMode = "normal"; }; }
          ];
        };

        move = {
          bind = [
            { key = "left"; action = { MovePane = "left"; }; }
            { key = "down"; action = { MovePane = "down"; }; }
            { key = "up"; action = { MovePane = "up"; }; }
            { key = "right"; action = { MovePane = "right"; }; }
            { key = "h"; action = { MovePane = "left"; }; }
            { key = "Ctrl h"; action = { SwitchToMode = "normal"; }; }
            { key = "j"; action = { MovePane = "down"; }; }
            { key = "k"; action = { MovePane = "up"; }; }
            { key = "l"; action = { MovePane = "right"; }; }
            { key = "n"; action = { MovePane = null; }; }
            { key = "p"; action = { MovePaneBackwards = null; }; }
            { key = "tab"; action = { MovePane = null; }; }
          ];
        };

        scroll = {
          bind = [
            { key = "e"; action = [ { EditScrollback = null; } { SwitchToMode = "normal"; } ]; }
            { key = "s"; action = [ { SwitchToMode = "entersearch"; } { SearchInput = 0; } ]; }
          ];
        };

        search = {
          bind = [
            { key = "c"; action = { SearchToggleOption = "CaseSensitivity"; }; }
            { key = "n"; action = { Search = "down"; }; }
            { key = "o"; action = { SearchToggleOption = "WholeWord"; }; }
            { key = "p"; action = { Search = "up"; }; }
            { key = "w"; action = { SearchToggleOption = "Wrap"; }; }
          ];
        };

        session = {
          bind = [
            {
              key = "c";
              action = [
                {
                  LaunchOrFocusPlugin = "configuration";
                  floating = true;
                  move_to_focused_tab = true;
                }
                { SwitchToMode = "normal"; }
              ];
            }
            { key = "Ctrl o"; action = { SwitchToMode = "normal"; }; }
            {
              key = "p";
              action = [
                {
                  LaunchOrFocusPlugin = "plugin-manager";
                  floating = true;
                  move_to_focused_tab = true;
                }
                { SwitchToMode = "normal"; }
              ];
            }
            {
              key = "w";
              action = [
                {
                  LaunchOrFocusPlugin = "session-manager";
                  floating = true;
                  move_to_focused_tab = true;
                }
                { SwitchToMode = "normal"; }
              ];
            }
          ];
        };

        shared_except = [
          {
            except = [ "locked" ];
            bind = [
              { key = "Alt left"; action = { MoveFocusOrTab = "left"; }; }
              { key = "Alt down"; action = { MoveFocus = "down"; }; }
              { key = "Alt up"; action = { MoveFocus = "up"; }; }
              { key = "Alt right"; action = { MoveFocusOrTab = "right"; }; }
              { key = "Alt +"; action = { Resize = "Increase"; }; }
              { key = "Alt -"; action = { Resize = "Decrease"; }; }
              { key = "Alt ="; action = { Resize = "Increase"; }; }
              { key = "Alt ["; action = { PreviousSwapLayout = null; }; }
              { key = "Alt ]"; action = { NextSwapLayout = null; }; }
              { key = "Alt f"; action = { ToggleFloatingPanes = null; }; }
              { key = "Ctrl g"; action = { SwitchToMode = "locked"; }; }
              { key = "Alt h"; action = { MoveFocusOrTab = "left"; }; }
              { key = "Alt i"; action = { MoveTab = "left"; }; }
              { key = "Alt j"; action = { MoveFocus = "down"; }; }
              { key = "Alt k"; action = { MoveFocus = "up"; }; }
              { key = "Alt l"; action = { MoveFocusOrTab = "right"; }; }
              { key = "Alt n"; action = { NewPane = null; }; }
              { key = "Alt d"; action = { NewPane = "down"; }; }
              { key = "Alt x"; action = { CloseFocus = null; }; }
              { key = "Alt o"; action = { MoveTab = "right"; }; }
              { key = "Ctrl q"; action = { Quit = null; }; }
            ];
          }
          {
            except = [ "locked" "move" ];
            bind = [
              { key = "Ctrl h"; action = { SwitchToMode = "move"; }; }
            ];
          }
          {
            except = [ "locked" "session" ];
            bind = [
              { key = "Ctrl o"; action = { SwitchToMode = "session"; }; }
            ];
          }
          {
            except = [ "locked" "scroll" "search" "tmux" ];
            bind = [
              { key = "Ctrl b"; action = { SwitchToMode = "tmux"; }; }
            ];
          }
          {
            except = [ "locked" "scroll" "search" ];
            bind = [
              { key = "Ctrl s"; action = { SwitchToMode = "scroll"; }; }
            ];
          }
          {
            except = [ "locked" "tab" ];
            bind = [
              { key = "Ctrl t"; action = { SwitchToMode = "tab"; }; }
            ];
          }
          {
            except = [ "locked" "pane" ];
            bind = [
              { key = "Ctrl p"; action = { SwitchToMode = "pane"; }; }
            ];
          }
          {
            except = [ "locked" "resize" ];
            bind = [
              { key = "Ctrl n"; action = { SwitchToMode = "resize"; }; }
            ];
          }
          {
            except = [ "normal" "locked" "entersearch" ];
            bind = [
              { key = "enter"; action = { SwitchToMode = "normal"; }; }
            ];
          }
          {
            except = [ "normal" "locked" "entersearch" "renametab" "renamepane" ];
            bind = [
              { key = "esc"; action = { SwitchToMode = "normal"; }; }
            ];
          }
        ];

        shared_among = [
          {
            among = [ "pane" "tmux" ];
            bind = [
              { key = "x"; action = [ { CloseFocus = null; } { SwitchToMode = "normal"; } ]; }
            ];
          }
          {
            among = [ "scroll" "search" ];
            bind = [
              { key = "PageDown"; action = { PageScrollDown = null; }; }
              { key = "PageUp"; action = { PageScrollUp = null; }; }
              { key = "left"; action = { PageScrollUp = null; }; }
              { key = "down"; action = { ScrollDown = null; }; }
              { key = "up"; action = { ScrollUp = null; }; }
              { key = "right"; action = { PageScrollDown = null; }; }
              { key = "Ctrl b"; action = { PageScrollUp = null; }; }
              { key = "Ctrl c"; action = [ { ScrollToBottom = null; } { SwitchToMode = "normal"; } ]; }
              { key = "d"; action = { HalfPageScrollDown = null; }; }
              { key = "Ctrl f"; action = { PageScrollDown = null; }; }
              { key = "h"; action = { PageScrollUp = null; }; }
              { key = "j"; action = { ScrollDown = null; }; }
              { key = "k"; action = { ScrollUp = null; }; }
              { key = "l"; action = { PageScrollDown = null; }; }
              { key = "Ctrl s"; action = { SwitchToMode = "normal"; }; }
              { key = "u"; action = { HalfPageScrollUp = null; }; }
            ];
          }
          {
            among = [ "renametab" "renamepane" ];
            bind = [
              { key = "Ctrl c"; action = { SwitchToMode = "normal"; }; }
            ];
          }
          {
            among = [ "session" "tmux" ];
            bind = [
              { key = "d"; action = { Detach = null; }; }
            ];
          }
        ];

        entersearch = {
          bind = [
            { key = "Ctrl c"; action = { SwitchToMode = "scroll"; }; }
            { key = "esc"; action = { SwitchToMode = "scroll"; }; }
            { key = "enter"; action = { SwitchToMode = "search"; }; }
          ];
        };

        renametab = {
          bind = [
            { key = "esc"; action = [ { UndoRenameTab = null; } { SwitchToMode = "tab"; } ]; }
          ];
        };

        renamepane = {
          bind = [
            { key = "esc"; action = [ { UndoRenamePane = null; } { SwitchToMode = "pane"; } ]; }
          ];
        };

        tmux = {
          bind = [
            { key = "left"; action = [ { MoveFocus = "left"; } { SwitchToMode = "normal"; } ]; }
            { key = "down"; action = [ { MoveFocus = "down"; } { SwitchToMode = "normal"; } ]; }
            { key = "up"; action = [ { MoveFocus = "up"; } { SwitchToMode = "normal"; } ]; }
            { key = "right"; action = [ { MoveFocus = "right"; } { SwitchToMode = "normal"; } ]; }
            { key = "space"; action = { NextSwapLayout = null; }; }
            { key = "d"; action = [ { NewPane = "down"; } { SwitchToMode = "normal"; } ]; }
            { key = "r"; action = [ { NewPane = "right"; } { SwitchToMode = "normal"; } ]; }
            { key = ","; action = { SwitchToMode = "renametab"; }; }
            { key = "["; action = { SwitchToMode = "scroll"; }; }
            { key = "Ctrl b"; action = [ { Write = 2; } { SwitchToMode = "normal"; } ]; }
            { key = "c"; action = [ { NewTab = null; } { SwitchToMode = "normal"; } ]; }
            { key = "h"; action = [ { MoveFocus = "left"; } { SwitchToMode = "normal"; } ]; }
            { key = "j"; action = [ { MoveFocus = "down"; } { SwitchToMode = "normal"; } ]; }
            { key = "k"; action = [ { MoveFocus = "up"; } { SwitchToMode = "normal"; } ]; }
            { key = "l"; action = [ { MoveFocus = "right"; } { SwitchToMode = "normal"; } ]; }
            { key = "n"; action = [ { GoToNextTab = null; } { SwitchToMode = "normal"; } ]; }
            { key = "o"; action = { FocusNextPane = null; }; }
            { key = "p"; action = [ { GoToPreviousTab = null; } { SwitchToMode = "normal"; } ]; }
            { key = "z"; action = [ { ToggleFocusFullscreen = null; } { SwitchToMode = "normal"; } ]; }
          ];
        };
      };

      plugins = {
        about = { location = "zellij:about"; };
        compact-bar = { location = "zellij:compact-bar"; };
        configuration = { location = "zellij:configuration"; };
        filepicker = {
          location = "zellij:strider";
          cwd = "/";
        };
        plugin-manager = { location = "zellij:plugin-manager"; };
        session-manager = { location = "zellij:session-manager"; };
        status-bar = { location = "zellij:status-bar"; };
        strider = { location = "zellij:strider"; };
        tab-bar = { location = "zellij:tab-bar"; };
        welcome-screen = {
          location = "zellij:session-manager";
          welcome_screen = true;
        };
      };
    };
  };
}
